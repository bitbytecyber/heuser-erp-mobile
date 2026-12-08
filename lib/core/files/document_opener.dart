import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

/// Writes downloaded bytes to the app's temporary folder and opens them in
/// the system viewer. Returns `false` when nothing could open the file.
class DocumentOpener {
  /// Creates the opener. [tempDir] lets tests avoid the platform channel.
  DocumentOpener({Future<Directory> Function()? tempDir})
    : _tempDir = tempDir ?? getTemporaryDirectory;

  final Future<Directory> Function() _tempDir;

  /// Saves [bytes] as [fileName] and opens it, typed by its extension
  /// (a PDF when the extension is unknown).
  Future<bool> open(Uint8List bytes, String fileName) async {
    try {
      final dir = await _tempDir();
      final safe = fileName.replaceAll(RegExp('[^A-Za-z0-9_.-]'), '_');
      final file = File('${dir.path}/$safe');
      await file.writeAsBytes(bytes, flush: true);
      final r = await OpenFilex.open(
        file.path,
        type: mimeTypeFor(fileName) ?? 'application/pdf',
      );
      return r.type == ResultType.done;
    } on Object catch (e) {
      debugPrint('DocumentOpener: $e');
      return false;
    }
  }
}

/// The MIME type of [fileName] by its extension, or `null` when unknown.
String? mimeTypeFor(String fileName) {
  final dot = fileName.lastIndexOf('.');
  if (dot < 0) return null;
  return switch (fileName.substring(dot + 1).toLowerCase()) {
    'pdf' => 'application/pdf',
    'jpg' || 'jpeg' || 'jfif' || 'jpe' => 'image/jpeg',
    'png' => 'image/png',
    'gif' => 'image/gif',
    'webp' => 'image/webp',
    'heic' => 'image/heic',
    'heif' => 'image/heif',
    'bmp' => 'image/bmp',
    'tif' || 'tiff' => 'image/tiff',
    'doc' => 'application/msword',
    'docx' =>
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'xls' => 'application/vnd.ms-excel',
    'xlsx' =>
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'ppt' => 'application/vnd.ms-powerpoint',
    'pptx' => 'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    'csv' => 'text/csv',
    'txt' => 'text/plain',
    'rtf' => 'application/rtf',
    'odt' => 'application/vnd.oasis.opendocument.text',
    _ => null,
  };
}
