import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:intl/intl.dart';

/// When a class meets, as parts for the page's sentence.
typedef ClassSchedule = ({
  bool series,
  String day,
  String time,
  String from,
  String to,
});

String _hm(String hms) => hms.length >= 5 ? hms.substring(0, 5) : hms;

String _date(String? iso) {
  final d = DateTime.tryParse(iso ?? '');
  return d == null ? (iso ?? '') : DateFormat('d MMM').format(d);
}

/// [c]'s schedule: weekday name, time, first and last dates.
ClassSchedule classSchedule(PeerClassRow c) => (
  series: c.series,
  day: DateFormat('EEEE').format(DateTime(2024, 1, 1 + c.weekday)),
  time: '${_hm(c.startsAt)}–${_hm(c.endsAt)}',
  from: _date(c.startsOn),
  to: _date(c.until),
);

/// A session's "Thu 3 Dec, 14:00–15:00".
String sessionLabel(PeerSessionRow s) {
  final d = DateTime.tryParse(s.date);
  final day = d == null ? s.date : DateFormat('EEE d MMM').format(d);
  return '$day, ${_hm(s.startsAt)}–${_hm(s.endsAt)}';
}

/// The tutor's sessions from today on, going ahead and cancelled together,
/// by date and time (a session listed in both counts once).
List<PeerSessionRow> sessionsInOrder(PeerClassRow c) {
  final seen = <int>{};
  return [
    for (final s in [...c.upcoming, ...c.cancelledSessions])
      if (seen.add(s.id)) s,
  ]..sort(
    (a, b) => '${a.date} ${a.startsAt}'.compareTo('${b.date} ${b.startsAt}'),
  );
}

/// Offers waiting for the student's answer.
List<TutorApprovalRow> openOffers(List<TutorApprovalRow> all) =>
    all.where((a) => a.status == ApprovalStatus.offered).toList();

/// Approvals the student can still withdraw (an application or an offer).
bool canWithdrawApproval(TutorApprovalRow a) =>
    a.status == ApprovalStatus.applied || a.status == ApprovalStatus.offered;

/// The subjects the student can run classes in.
List<TutorApprovalRow> approvedTutoring(List<TutorApprovalRow> all) =>
    all.where((a) => a.status == ApprovalStatus.approved).toList();

/// What the class form says before sending.
enum ClassFormProblem {
  /// No subject (approval) chosen.
  pickSubject,

  /// No title.
  needsTitle,

  /// No period.
  pickPeriod,

  /// No room.
  pickRoom,

  /// No first date, or before today.
  pickDate,

  /// The series ends before it starts.
  endBeforeStart,

  /// Fewer than one place.
  badCapacity,

  /// More places than the room seats.
  overRoom,
}

/// The class form's own checks (the server checks again: clashes, rooms
/// taken, closed days). Keys are the backend's field names.
Map<String, ClassFormProblem> checkClassForm({
  required int? approval,
  required String title,
  required int? period,
  required RoomOption? room,
  required DateTime? startsOn,
  required DateTime? until,
  required int? capacity,
  required DateTime today,
}) {
  final day = DateTime(today.year, today.month, today.day);
  return {
    if (approval == null) 'approval': ClassFormProblem.pickSubject,
    if (title.trim().isEmpty) 'title': ClassFormProblem.needsTitle,
    if (period == null) 'period': ClassFormProblem.pickPeriod,
    if (room == null) 'room': ClassFormProblem.pickRoom,
    if (startsOn == null || startsOn.isBefore(day))
      'starts_on': ClassFormProblem.pickDate,
    if (startsOn != null && until != null && until.isBefore(startsOn))
      'until': ClassFormProblem.endBeforeStart,
    if (capacity == null || capacity < 1)
      'capacity': ClassFormProblem.badCapacity
    else if (room?.capacity != null && capacity > room!.capacity!)
      'capacity': ClassFormProblem.overRoom,
  };
}
