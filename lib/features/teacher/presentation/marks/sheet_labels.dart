import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// The pill for a section's marks sheet status (`null`: not sent).
RowPill sheetPill(BuildContext context, String? status) {
  final t = Translations.of(context).teacher.marks;
  return switch (status) {
    'submitted' => (label: t.sheetSubmitted, tone: HTone.info),
    'approved' => (label: t.sheetApproved, tone: HTone.success),
    'returned' => (label: t.sheetReturned, tone: HTone.danger),
    _ => (label: t.sheetNotSent, tone: HTone.neutral),
  };
}
