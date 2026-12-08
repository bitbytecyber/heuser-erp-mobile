import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// A session type in words ("Wellness", "Academic", "Career").
String kindLabel(BuildContext context, String kind) =>
    Translations.of(context).counselling.kind[kind] ?? kind;

/// A session status in words.
String statusLabel(BuildContext context, String status) =>
    Translations.of(context).counselling.status[status] ?? status;

/// The pill tone of a session status.
HTone statusTone(String status) => switch (status) {
  'proposed' => HTone.info,
  'held' => HTone.success,
  'missed' => HTone.warning,
  _ => HTone.neutral,
};

/// The pill tone of a commitment status.
HTone commitmentTone(String status) => switch (status) {
  'accepted' || 'kept' => HTone.success,
  'rejected' || 'broken' || 'not_answered' => HTone.danger,
  'awaiting' => HTone.warning,
  _ => HTone.neutral,
};

/// When a session happened or is planned: "Mon 30 Nov" for a held one,
/// "Thu 3 Dec, 09:00" for a proposed one.
String sessionWhen(CounsellingSession s) => s.heldOn != null
    ? isoDateLabel(s.heldOn, 'EEE d MMM')
    : isoDateLabel(s.scheduledAt, 'EEE d MMM, HH:mm');

/// "Attendance 97.7%" or, before the % counts, "340 of 348 classes".
String attendanceLine(
  BuildContext context, {
  required double? percent,
  required int attended,
  required int delivered,
}) {
  final t = Translations.of(context).counselling;
  if (percent != null) return t.attendance(percent: percentText(percent));
  return t.attendanceCount(n: delivered, attended: attended);
}

/// "97.7", "100" (one decimal only when there is one).
String percentText(double percent) => percent == percent.roundToDouble()
    ? percent.toStringAsFixed(0)
    : percent.toStringAsFixed(1);
