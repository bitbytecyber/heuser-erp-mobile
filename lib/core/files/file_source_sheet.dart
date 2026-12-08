import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// "Add a file": camera, photo library or a document, as an action sheet.
abstract final class FileSourceSheet {
  /// Shows the chooser; resolves with the source or `null`. [fileLabel]
  /// replaces "Choose a file (PDF or image)" where more types are taken.
  static Future<FileSource?> show(BuildContext context, {String? fileLabel}) {
    final t = Translations.of(context);
    return HActionSheet.show<FileSource>(
      context,
      title: t.documents.pickTitle,
      cancelLabel: t.common.cancel,
      actions: [
        HSheetAction(
          label: t.documents.camera,
          value: FileSource.camera,
          icon: HIcons.camera,
        ),
        HSheetAction(
          label: t.documents.gallery,
          value: FileSource.gallery,
          icon: HIcons.gallery,
        ),
        HSheetAction(
          label: fileLabel ?? t.documents.pickFile,
          value: FileSource.document,
          icon: HIcons.file,
        ),
      ],
    );
  }
}
