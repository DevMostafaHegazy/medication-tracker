import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Local-file side of backup export and restore.
abstract final class BackupFileStore {
  static Future<Directory> imagesDirectory() async {
    final Directory support = await getApplicationSupportDirectory();
    final Directory folder = Directory(p.join(support.path, 'prescriptions'));
    if (!await folder.exists()) await folder.create(recursive: true);
    return folder;
  }

  static Future<void> deleteRestored(Set<String> paths) async {
    for (final String path in paths) {
      try {
        final File file = File(path);
        if (await file.exists()) await file.delete();
      } on FileSystemException {
        // Continue cleanup if a single file is locked.
      }
    }
  }

  static Future<void> deleteUnusedImages(
    Set<String> restored,
    Set<String> old,
  ) async {
    for (final String path in old) {
      if (restored.contains(path)) continue;
      try {
        final File file = File(path);
        if (await file.exists()) await file.delete();
      } on FileSystemException {
        // Keep restoring even if an orphan image cannot be removed.
      }
    }
  }
}
