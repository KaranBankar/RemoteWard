import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/constants/app_constants.dart';

class StorageException implements Exception {
  StorageException(this.message);
  final String message;
}

class StoredFile {
  const StoredFile({required this.label, required this.reference});

  final String label;
  final String reference;
}

class MediaStorageService {
  static const _channel = MethodChannel(AppConstants.mediaStoreChannel);

  Future<String> saveMedia({
    required String sourcePath,
    required bool isVideo,
  }) async {
    final source = File(sourcePath);
    if (!await source.exists()) {
      throw StorageException('A selected file is no longer available.');
    }
    final staged = await _stage(source, isVideo: isVideo);
    if (!Platform.isAndroid) {
      final saved = await _copyIntoDocuments(
        staged,
        subfolder: AppConstants.mediaSubfolder,
      );
      return saved.path;
    }
    final saved = await _saveAndroid(
      sourcePath: staged.path,
      relativeDir: '${AppConstants.storageFolder}/${AppConstants.mediaSubfolder}',
      displayName: p.basename(staged.path),
    );
    return saved.reference;
  }

  Future<StoredFile> saveCsv(String csv) async {
    final stamp = DateTime.now();
    final name =
        '${AppConstants.csvFilePrefix}'
        '${stamp.year}${_two(stamp.month)}${_two(stamp.day)}_'
        '${_two(stamp.hour)}${_two(stamp.minute)}${_two(stamp.second)}.csv';
    final tempDir = await getTemporaryDirectory();
    final staged = File(p.join(tempDir.path, name));
    await staged.writeAsString(csv, flush: true);

    if (!Platform.isAndroid) {
      final saved = await _copyIntoDocuments(staged, subfolder: null);
      return StoredFile(label: saved.path, reference: saved.path);
    }
    return _saveAndroid(
      sourcePath: staged.path,
      relativeDir: AppConstants.storageFolder,
      displayName: name,
    );
  }

  Future<StoredFile> _saveAndroid({
    required String sourcePath,
    required String relativeDir,
    required String displayName,
  }) async {
    try {
      final result = await _channel.invokeMapMethod<String, String>(
        'saveToDownloads',
        {
          'sourcePath': sourcePath,
          'relativeDir': relativeDir,
          'displayName': displayName,
        },
      );
      final reference = result?['uri'];
      if (result == null || reference == null || reference.isEmpty) {
        throw StorageException('Could not save the file into Downloads.');
      }
      return StoredFile(
        label: result['label'] ?? 'Downloads/$relativeDir/$displayName',
        reference: reference,
      );
    } on StorageException {
      rethrow;
    } on PlatformException catch (error) {
      throw StorageException(
        error.message ?? 'Could not save the file into Downloads.',
      );
    }
  }

  Future<File> _stage(File source, {required bool isVideo}) async {
    final tempDir = await getTemporaryDirectory();
    var ext = p.extension(source.path).toLowerCase();
    if (ext.isEmpty) ext = isVideo ? '.mp4' : '.jpg';
    final name = 'rw_${DateTime.now().microsecondsSinceEpoch}$ext';
    return source.copy(p.join(tempDir.path, name));
  }

  Future<File> _copyIntoDocuments(
    File staged, {
    required String? subfolder,
  }) async {
    final docs = await getApplicationDocumentsDirectory();
    final folder = Directory(
      subfolder == null
          ? p.join(docs.path, AppConstants.storageFolder)
          : p.join(docs.path, AppConstants.storageFolder, subfolder),
    );
    await folder.create(recursive: true);
    final saved = await staged.copy(p.join(folder.path, p.basename(staged.path)));
    if (await staged.exists()) {
      await staged.delete();
    }
    return saved;
  }

  String _two(int value) => value.toString().padLeft(2, '0');
}
