import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Copies chosen prescription images into the app's private support folder.
class ImageStorageService {
  ImageStorageService({ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;
  Directory? _folder;

  Future<Directory> _imageDirectory() async {
    if (_folder != null) return _folder!;
    final Directory support = await getApplicationSupportDirectory();
    final Directory folder = Directory(p.join(support.path, 'prescriptions'));
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }
    _folder = folder;
    return folder;
  }

  Future<List<String>> pickFromGallery() async {
    final List<XFile> files = await _picker.pickMultiImage(
      imageQuality: 92,
      maxWidth: 2800,
    );
    final List<String> saved = <String>[];
    for (final XFile file in files) {
      saved.add(await _persist(file));
    }
    return saved;
  }

  Future<String?> pickFromCamera() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 92,
      maxWidth: 2800,
    );
    if (file == null) return null;
    return _persist(file);
  }

  Future<String> _persist(XFile file) async {
    final Directory folder = await _imageDirectory();
    final String extension = p.extension(file.path).isEmpty
        ? '.jpg'
        : p.extension(file.path).toLowerCase();
    final String name =
        'rx_${DateTime.now().microsecondsSinceEpoch}_${file.name.hashCode.abs()}$extension';
    final String target = p.join(folder.path, name);
    await File(file.path).copy(target);
    return target;
  }

  Future<void> delete(String path) async {
    try {
      final File file = File(path);
      if (await file.exists()) await file.delete();
    } on FileSystemException {
      // A missing image should not block other cleanup.
    }
  }
}
