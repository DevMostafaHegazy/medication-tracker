import 'dart:io';

import 'package:drift/drift.dart';
import 'package:rxdart/rxdart.dart';

import '../../domain/entities/visit.dart';
import '../../domain/repositories/visit_repository.dart';
import '../database/app_database.dart';
import '../database/daos/visit_dao.dart';
import 'app_mappers.dart';

/// Drift-backed implementation of [VisitRepository].
class VisitRepositoryImpl implements VisitRepository {
  VisitRepositoryImpl(this._db) : _dao = _db.visitDao;

  final AppDatabase _db;
  final VisitDao _dao;

  @override
  Stream<List<Visit>> watchAll() {
    return Rx.combineLatest2(
      _dao.watchVisits(),
      _dao.watchPhotos(),
      (List<VisitRow> visits, List<VisitPhotoRow> photos) =>
          _merge(visits, photos),
    );
  }

  @override
  Future<List<Visit>> getAll() async {
    return _merge(await _dao.allVisits(), await _dao.allPhotos());
  }

  @override
  Future<Visit?> getById(int id) async {
    final VisitRow? row = await _dao.visitById(id);
    if (row == null) return null;
    final List<VisitPhotoRow> photos = await _dao.photosFor(id);
    return _toDomain(row, photos);
  }

  @override
  Future<int> save(Visit visit) async {
    return _db.transaction(() async {
      final VisitRowsCompanion row = VisitRowsCompanion(
        doctorId: Value<int>(visit.doctorId),
        date: Value<DateTime>(
          DateTime(visit.date.year, visit.date.month, visit.date.day),
        ),
        reason: Value<String>(visit.reason.trim()),
        notes: Value<String>(visit.notes.trim()),
        nextVisitDate: Value<DateTime?>(visit.nextVisitDate),
        createdAt: Value<DateTime>(visit.createdAt),
      );
      int id;
      if (visit.id == null) {
        id = await _dao.insertVisit(row);
      } else {
        id = visit.id!;
        await _dao.updateVisit(id, row);
      }

      final List<VisitPhotoRow> existing = await _dao.photosFor(id);
      final Set<String> incomingPaths = visit.photos
          .map((VisitPhoto photo) => photo.path)
          .toSet();
      for (final VisitPhotoRow old in existing) {
        if (!incomingPaths.contains(old.path)) {
          await _dao.deletePhoto(old.id);
          await _deleteFile(old.path);
        }
      }
      final Set<String> existingPaths = existing
          .map((VisitPhotoRow photo) => photo.path)
          .toSet();
      for (int index = 0; index < visit.photos.length; index++) {
        final VisitPhoto photo = visit.photos[index];
        if (existingPaths.contains(photo.path)) continue;
        await _dao.insertPhoto(
          VisitPhotoRowsCompanion(
            visitId: Value<int>(id),
            path: Value<String>(photo.path),
            position: Value<int>(index),
          ),
        );
      }
      return id;
    });
  }

  @override
  Future<void> delete(int id) async {
    final List<VisitPhotoRow> photos = await _dao.photosFor(id);
    await _dao.deleteVisit(id);
    for (final VisitPhotoRow photo in photos) {
      await _deleteFile(photo.path);
    }
  }

  List<Visit> _merge(List<VisitRow> visits, List<VisitPhotoRow> photos) {
    final Map<int, List<VisitPhotoRow>> byVisit = <int, List<VisitPhotoRow>>{};
    for (final VisitPhotoRow photo in photos) {
      byVisit.putIfAbsent(photo.visitId, () => <VisitPhotoRow>[])..add(photo);
    }
    return visits
        .map(
          (VisitRow row) =>
              _toDomain(row, byVisit[row.id] ?? const <VisitPhotoRow>[]),
        )
        .toList(growable: false);
  }

  Visit _toDomain(VisitRow row, List<VisitPhotoRow> photos) {
    return Visit(
      id: row.id,
      doctorId: row.doctorId,
      date: row.date,
      reason: row.reason,
      notes: row.notes,
      nextVisitDate: row.nextVisitDate,
      photos: photos.map(AppMappers.visitPhoto).toList(growable: false),
      createdAt: row.createdAt,
    );
  }

  Future<void> _deleteFile(String path) async {
    try {
      final File file = File(path);
      if (await file.exists()) await file.delete();
    } on FileSystemException {
      // A missing photo must not block deleting or saving the record.
    }
  }
}
