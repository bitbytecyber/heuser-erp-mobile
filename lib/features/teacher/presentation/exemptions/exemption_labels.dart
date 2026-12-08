import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// "Wed 3 Dec · 10:00–11:30".
String exemptionWindow(BuildContext context, Exemption e) =>
    Translations.of(context).teacher.exemptions.window(
      date: isoDateLabel(e.date, 'EEE d MMM'),
      from: hhmm(minutesOf(e.startsAt) ?? 0),
      to: hhmm(minutesOf(e.endsAt) ?? 0),
    );

/// Where it stands on [today]: on today, coming (its day), ended or
/// cancelled.
RowPill exemptionPill(BuildContext context, Exemption e, DateTime today) {
  final t = Translations.of(context).teacher.exemptions;
  return switch (e.status) {
    'cancelled' => (label: t.statusCancelled, tone: HTone.neutral),
    'past' => (label: t.statusPast, tone: HTone.neutral),
    _ when e.date == isoDay(today) => (
      label: t.statusToday,
      tone: HTone.warning,
    ),
    _ => (label: isoDateLabel(e.date, 'd MMM'), tone: HTone.info),
  };
}

/// What it is for, as the Issuer wrote it (the note), else the category.
String exemptionTitle(Exemption e) =>
    e.note.isNotEmpty ? e.note : (e.category?.name ?? e.label);

/// The category and the department it was issued for.
String exemptionReason(Exemption e) => [
  e.category?.name,
  e.department?.name,
].whereType<String>().where((x) => x.isNotEmpty).join(' · ');
