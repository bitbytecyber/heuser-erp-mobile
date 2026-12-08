import 'package:heuser_erp_mobile/features/parent/data/models/ward_meeting.dart';
import 'package:heuser_erp_mobile/features/parent/domain/parent_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';

/// Something on Today that waits on the Guardian.
sealed class AttentionItem {
  const AttentionItem();
}

/// An uninformed absence whose documents may still be sent (2 working days).
final class DocumentsDue extends AttentionItem {
  /// Creates the item.
  const DocumentsDue(this.absence);

  /// The absence.
  final AbsenceRow absence;
}

/// A meeting the family is called to, not yet held.
final class MeetingComing extends AttentionItem {
  /// Creates the item.
  const MeetingComing(this.meeting);

  /// The meeting.
  final WardMeeting meeting;
}

/// A leave request still waiting for the Dean or the Head of Academics.
final class LeaveWaiting extends AttentionItem {
  /// Creates the item.
  const LeaveWaiting(this.request);

  /// The request.
  final LeaveRow request;
}

/// What needs the Guardian today, most urgent first: documents due (they
/// have a deadline), then meetings (soonest first, unscheduled last), then
/// leave waiting for a decision. A read-only Ward never asks for documents.
List<AttentionItem> attentionFor(ParentHome home, {required bool canAct}) {
  final leave = home.leave;
  final docs = [
    if (canAct)
      for (final a in leave?.absences ?? const <AbsenceRow>[])
        if (a.canSendDocuments && a.id != null) DocumentsDue(a),
  ]..sort((a, b) => _due(a).compareTo(_due(b)));
  final meetings = [
    for (final m in home.meetings)
      if (m.upcoming) MeetingComing(m),
  ];
  final waiting = [
    for (final r in leave?.leave ?? const <LeaveRow>[])
      if (r.status == LeaveStatus.pending) LeaveWaiting(r),
  ];
  return [...docs, ...meetings, ...waiting];
}

String _due(DocumentsDue d) => d.absence.documentsDueBy ?? d.absence.date;
