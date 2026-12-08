import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';
import 'package:intl/intl.dart';

/// Where a request stands.
RowPill meetingPill(BuildContext context, String status) {
  final t = Translations.of(context).teacher.meetings;
  return switch (status) {
    'responded' => (label: t.responded, tone: HTone.success),
    'closed' => (label: t.closed, tone: HTone.neutral),
    _ => (label: t.pending, tone: HTone.warning),
  };
}

/// A reason's words.
String actionLabel(BuildContext context, String key) =>
    Translations.of(context).teacher.meetings.act[key] ?? key;

/// "Wed 3 Dec, 2:30 pm" in the device's zone, or `''`.
String meetingWhen(String? iso) {
  final d = iso == null ? null : DateTime.tryParse(iso)?.toLocal();
  return d == null ? '' : DateFormat('EEE d MMM, h:mm a').format(d);
}
