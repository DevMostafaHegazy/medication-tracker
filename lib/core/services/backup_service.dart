import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:file_selector/file_selector.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/database/app_database.dart';
import '../l10n/l10n.dart';
import 'backup_files.dart';
import 'backup_json.dart';

/// Thrown when a picked file is not a valid Medication Tracker backup.
class BackupValidationException implements Exception {
  const BackupValidationException();
}

/// ZIP backup containing all database rows and prescription images.
class BackupService {
  static const String _format = 'medication-tracker-backup';
  static const int _version = 1;

  Future<String> createBackup(AppDatabase db, AppLocalizations l10n) async {
    final List<MedicationRow> medications = await db
        .select(db.medicationRows)
        .get();
    final List<PhaseRow> phases = await db.select(db.phaseRows).get();
    final List<DoseLogRow> logs = await db.select(db.doseLogRows).get();
    final List<DoctorRow> doctors = await db.select(db.doctorRows).get();
    final List<VisitRow> visits = await db.select(db.visitRows).get();
    final List<VisitPhotoRow> photos = await db.select(db.visitPhotoRows).get();

    final Archive archive = Archive();
    final List<Map<String, dynamic>> photoPayload = <Map<String, dynamic>>[];
    for (final VisitPhotoRow photo in photos) {
      final File file = File(photo.path);
      if (!await file.exists()) {
        throw const FileSystemException('Prescription photo is missing');
      }
      final String name =
          'images/photo_${photo.id}${p.extension(photo.path).toLowerCase()}';
      final List<int> bytes = await file.readAsBytes();
      archive.addFile(ArchiveFile(name, bytes.length, bytes));
      final Map<String, dynamic> json = photo.toJson(
        serializer: BackupJson.serializer,
      );
      json['path'] = name;
      photoPayload.add(json);
    }

    final Map<String, Object?> payload = <String, Object?>{
      'format': _format,
      'version': _version,
      'exportedAt': DateTime.now().toIso8601String(),
      'medications': medications
          .map((r) => r.toJson(serializer: BackupJson.serializer))
          .toList(),
      'phases': phases
          .map((r) => r.toJson(serializer: BackupJson.serializer))
          .toList(),
      'doseLogs': logs
          .map((r) => r.toJson(serializer: BackupJson.serializer))
          .toList(),
      'doctors': doctors
          .map((r) => r.toJson(serializer: BackupJson.serializer))
          .toList(),
      'visits': visits
          .map((r) => r.toJson(serializer: BackupJson.serializer))
          .toList(),
      'visitPhotos': photoPayload,
    };
    final List<int> manifest = utf8.encode(jsonEncode(payload));
    archive.addFile(ArchiveFile('backup.json', manifest.length, manifest));

    final List<int> zipBytes = ZipEncoder().encode(archive);
    final Directory temp = await getTemporaryDirectory();
    final String stamp = DateTime.now().toIso8601String().replaceAll(
      RegExp(r'[:.]'),
      '-',
    );
    final File output = File(
      p.join(temp.path, 'medication-tracker-$stamp.zip'),
    );
    await output.writeAsBytes(zipBytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: <XFile>[XFile(output.path)],
        subject: l10n.backupSubject,
      ),
    );
    return output.path;
  }

  Future<bool> restoreBackup({required AppDatabase db}) async {
    final XFile? picked = await openFile(
      acceptedTypeGroups: <XTypeGroup>[
        const XTypeGroup(
          label: 'ZIP',
          extensions: <String>['zip'],
          mimeTypes: <String>['application/zip'],
        ),
      ],
    );
    if (picked == null) return false;
    final List<int> zipBytes = await picked.readAsBytes();
    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(zipBytes, verify: true);
    } on Exception {
      throw const BackupValidationException();
    }
    final ArchiveFile? manifestFile = archive.find('backup.json');
    if (manifestFile == null) throw const BackupValidationException();
    final Map<String, dynamic> data;
    try {
      final decoded = jsonDecode(utf8.decode(manifestFile.content));
      if (decoded is! Map<String, dynamic>) {
        throw const BackupValidationException();
      }
      data = decoded;
    } on FormatException {
      throw const BackupValidationException();
    }
    if (data['format'] != _format || data['version'] != _version) {
      throw const BackupValidationException();
    }

    final Set<String> restoredPaths = <String>{};
    bool committed = false;
    try {
      final List<MedicationRow> medications = BackupJson.rows<MedicationRow>(
        data['medications'],
        (Map<String, dynamic> json) =>
            MedicationRow.fromJson(json, serializer: BackupJson.serializer),
      );
      final List<PhaseRow> phases = BackupJson.rows<PhaseRow>(
        data['phases'],
        (Map<String, dynamic> json) =>
            PhaseRow.fromJson(json, serializer: BackupJson.serializer),
      );
      final List<DoseLogRow> logs = BackupJson.rows<DoseLogRow>(
        data['doseLogs'],
        (Map<String, dynamic> json) =>
            DoseLogRow.fromJson(json, serializer: BackupJson.serializer),
      );
      final List<DoctorRow> doctors = BackupJson.rows<DoctorRow>(
        data['doctors'],
        (Map<String, dynamic> json) =>
            DoctorRow.fromJson(json, serializer: BackupJson.serializer),
      );
      final List<VisitRow> visits = BackupJson.rows<VisitRow>(
        data['visits'],
        (Map<String, dynamic> json) =>
            VisitRow.fromJson(json, serializer: BackupJson.serializer),
      );
      final List<Map<String, dynamic>> photoJson = BackupJson.maps(
        data['visitPhotos'],
      );
      final List<VisitPhotoRow> photos = <VisitPhotoRow>[];
      final Directory images = await BackupFileStore.imagesDirectory();
      for (final Map<String, dynamic> photoMap in photoJson) {
        final Map<String, dynamic> copy = Map<String, dynamic>.from(photoMap);
        final String relative = copy['path'] as String;
        final ArchiveFile? image = archive.find(relative);
        if (image == null) throw const BackupValidationException();
        final String filename =
            'restore_${DateTime.now().microsecondsSinceEpoch}_'
            '${p.basename(relative)}';
        final String absolute = p.join(images.path, filename);
        await File(absolute).writeAsBytes(image.content, flush: true);
        restoredPaths.add(absolute);
        copy['path'] = absolute;
        photos.add(
          VisitPhotoRow.fromJson(copy, serializer: BackupJson.serializer),
        );
      }

      final Set<String> oldPaths = <String>{
        ...(await db.select(db.visitPhotoRows).get()).map((r) => r.path),
      };
      await db.transaction(() async {
        await db.delete(db.visitPhotoRows).go();
        await db.delete(db.doseLogRows).go();
        await db.delete(db.phaseRows).go();
        await db.delete(db.medicationRows).go();
        await db.delete(db.visitRows).go();
        await db.delete(db.doctorRows).go();
        for (final DoctorRow row in doctors) {
          await db.into(db.doctorRows).insert(row.toCompanion(true));
        }
        for (final VisitRow row in visits) {
          await db.into(db.visitRows).insert(row.toCompanion(true));
        }
        for (final VisitPhotoRow row in photos) {
          await db.into(db.visitPhotoRows).insert(row.toCompanion(true));
        }
        for (final MedicationRow row in medications) {
          await db.into(db.medicationRows).insert(row.toCompanion(true));
        }
        for (final PhaseRow row in phases) {
          await db.into(db.phaseRows).insert(row.toCompanion(true));
        }
        for (final DoseLogRow row in logs) {
          await db.into(db.doseLogRows).insert(row.toCompanion(true));
        }
      });
      committed = true;
      await BackupFileStore.deleteUnusedImages(restoredPaths, oldPaths);
      return true;
    } on BackupValidationException {
      if (!committed) await BackupFileStore.deleteRestored(restoredPaths);
      rethrow;
    } on FormatException {
      if (!committed) await BackupFileStore.deleteRestored(restoredPaths);
      throw const BackupValidationException();
    } on TypeError {
      if (!committed) await BackupFileStore.deleteRestored(restoredPaths);
      throw const BackupValidationException();
    } on Exception {
      if (!committed) await BackupFileStore.deleteRestored(restoredPaths);
      rethrow;
    }
  }
}
