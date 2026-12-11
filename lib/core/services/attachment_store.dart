import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../utils/id_generator.dart';

/// Owns the photos the user attaches to transactions and people.
///
/// The image picker hands back a file in the OS cache directory, which the
/// system is free to purge at any time. Everything saved on a record goes
/// through [persist] first, which copies it into the app's own documents
/// folder under a generated name, so an attachment lives as long as the
/// record that points at it and can be collected into a backup.
class AttachmentStore {
  AttachmentStore._();

  static const String _dirName = 'attachments';

  /// Image types the app can display. Anything else is refused on restore.
  static const Set<String> allowedExtensions = {
    '.jpg',
    '.jpeg',
    '.png',
    '.webp',
    '.gif',
    '.heic',
    '.heif',
    '.bmp',
  };

  /// Overridable so tests don't need the path_provider platform channel.
  @visibleForTesting
  static Future<Directory> Function()? documentsDirectoryOverride;

  static Future<Directory> directory() async {
    final root = await (documentsDirectoryOverride?.call() ??
        getApplicationDocumentsDirectory());
    final dir = Directory(p.join(root.path, _dirName));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  static bool isAllowedImage(String path) =>
      allowedExtensions.contains(p.extension(path).toLowerCase());

  /// A fresh, unique file path inside the store keeping [originalName]'s
  /// extension. Only the extension is taken from the caller: the name
  /// itself is generated, so nothing in a picked or restored file name can
  /// steer where the copy lands.
  static Future<String> newPathFor(String originalName) async {
    final dir = await directory();
    final ext = p.extension(originalName).toLowerCase();
    return p.join(dir.path, '${IdGenerator.newId()}$ext');
  }

  /// Copies a freshly picked image into the store and returns the new path.
  /// A file already in the store is returned unchanged. If the copy fails
  /// the original path is returned, so picking a photo never blocks saving
  /// the transaction it belongs to.
  static Future<String> persist(String sourcePath) async {
    try {
      final dir = await directory();
      if (p.isWithin(dir.path, sourcePath)) return sourcePath;
      final source = File(sourcePath);
      if (!await source.exists()) return sourcePath;
      final target = await newPathFor(sourcePath);
      await source.copy(target);
      return target;
    } catch (e) {
      debugPrint('AttachmentStore.persist failed, keeping original: $e');
      return sourcePath;
    }
  }
}
