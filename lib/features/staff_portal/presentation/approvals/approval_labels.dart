import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// The words for an approval: its kind's short name, its line on the list
/// and who asked how.
extension ApprovalLabels on ApprovalItem {
  /// "Leave", "Peer tutors"… (the filter chips).
  static String kindName(ApprovalKind k, Translations t) {
    final a = t.staffPortal.approvals;
    return switch (k) {
      ApprovalKind.leave => a.kindLeave,
      ApprovalKind.tutor => a.kindTutor,
      ApprovalKind.crpAppeal => a.kindCrp,
      ApprovalKind.staffLeave => a.kindStaffLeave,
      ApprovalKind.admOffer => a.kindAdmOffer,
      ApprovalKind.admPlan => a.kindAdmPlan,
      ApprovalKind.admRejection => a.kindAdmRejection,
      ApprovalKind.admInterviewer => a.kindAdmInterviewer,
      ApprovalKind.unknown => a.all,
    };
  }

  /// One item's kind on its row ("Peer tutor", "CRP appeal").
  static String rowName(ApprovalKind k, Translations t) {
    final a = t.staffPortal.approvals;
    return switch (k) {
      ApprovalKind.leave => a.rowLeave,
      ApprovalKind.tutor => a.rowTutor,
      ApprovalKind.crpAppeal => a.rowCrp,
      ApprovalKind.staffLeave => a.rowStaffLeave,
      ApprovalKind.admOffer => a.rowAdmOffer,
      ApprovalKind.admPlan => a.rowAdmPlan,
      ApprovalKind.admRejection => a.rowAdmRejection,
      ApprovalKind.admInterviewer => a.rowAdmInterviewer,
      ApprovalKind.unknown => '',
    };
  }

  /// The glyph of the kind.
  IconData get icon => switch (kind) {
    ApprovalKind.leave || ApprovalKind.staffLeave => HIcons.calendar,
    ApprovalKind.tutor => HIcons.studies,
    ApprovalKind.crpAppeal => HIcons.review,
    ApprovalKind.admOffer => HIcons.offer,
    ApprovalKind.admPlan => HIcons.payment,
    ApprovalKind.admRejection => HIcons.review,
    ApprovalKind.admInterviewer => HIcons.person,
    ApprovalKind.unknown => HIcons.info,
  };

  /// The dates and length ("3–4 Dec · 2 days").
  String dates(Translations t) {
    final a = t.staffPortal.approvals;
    if (startDate == null || endDate == null) return '';
    final range = dateRangeLabel(startDate!, endDate!);
    final length = halfDay ? a.halfDay : a.days(n: days ?? 1);
    return '$range · $length';
  }

  /// The quiet line under the name on the list.
  String line(Translations t) {
    final a = t.staffPortal.approvals;
    return switch (kind) {
      ApprovalKind.leave => dates(t),
      ApprovalKind.tutor => a.tutorLine(subject: subject ?? ''),
      ApprovalKind.crpAppeal => group ?? programme ?? '',
      ApprovalKind.staffLeave => [
        if ((leaveType ?? '').isNotEmpty) leaveType!,
        dates(t),
      ].join(' · '),
      ApprovalKind.admOffer => [
        programme ?? '',
        if (percentLabel(scholarshipPercent) case final p
            when p.isNotEmpty && p != '0%')
          a.scholarshipLine(pct: p)
        else
          a.noScholarshipLine,
      ].where((s) => s.isNotEmpty).join(' · '),
      ApprovalKind.admPlan => [
        if ((plan ?? '').isNotEmpty) plan! else a.customPlan,
        programme ?? '',
      ].where((s) => s.isNotEmpty).join(' · '),
      ApprovalKind.admRejection => programme ?? '',
      ApprovalKind.admInterviewer => code,
      ApprovalKind.unknown => a.unknownKind,
    };
  }

  /// "Asked 1 Dec, 5:30 PM by a guardian".
  String asked(Translations t) =>
      t.staffPortal.approvals.asked(when: askedWhen(t));

  /// "1 Dec, 5:30 PM by a guardian" (under an "Asked" label).
  String askedWhen(Translations t) {
    final a = t.staffPortal.approvals;
    final when = isoDateLabel(filedAt, 'd MMM, h:mm a');
    final who = switch (via ?? filedAs) {
      'parent_email' => a.viaParentEmail,
      'guardian' => a.viaGuardian,
      'student' => a.viaStudent,
      _ => null,
    };
    return who == null ? when : '$when $who';
  }
}
