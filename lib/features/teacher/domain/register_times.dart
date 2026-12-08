// The door-closed and class-ended times (SOP §4.3 steps 5–6), as the server
// checks them in `register._check_times`: the door closes inside the class's
// own slot (from 15 minutes before it starts), the class ends after the door
// closed and by 15 minutes after its slot, and neither is later than now on
// the class's own day.

/// Minutes the server allows either side of the slot.
const kTimeGrace = 15;

/// What is wrong with a time, or `null`.
enum TimeProblem {
  /// Outside the slot's window.
  outsideSlot,

  /// Later than now.
  inFuture,

  /// The class ends before the door closed.
  beforeStart,
}

/// `HH:MM[:SS]` as minutes after midnight, or `null`.
int? minutesOf(String? hms) {
  if (hms == null) return null;
  final p = hms.split(':');
  if (p.length < 2) return null;
  final h = int.tryParse(p[0]);
  final m = int.tryParse(p[1]);
  return h == null || m == null ? null : h * 60 + m;
}

/// Minutes as `HH:MM`.
String hhmm(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:'
    '${(minutes % 60).toString().padLeft(2, '0')}';

/// The window a class allows: the earliest time either may be, when the slot
/// ends (the door's latest) and the latest the class may end.
typedef TimeWindow = ({int earliest, int ends, int latest});

/// The window for a class from [startsAt] to [endsAt].
TimeWindow timeWindow(String startsAt, String endsAt) {
  final s = minutesOf(startsAt) ?? 0;
  final e = minutesOf(endsAt) ?? s;
  return (
    earliest: (s - kTimeGrace).clamp(0, 24 * 60 - 1),
    ends: e,
    latest: (e + kTimeGrace).clamp(0, 24 * 60 - 1),
  );
}

/// What is wrong with the door-closed time [start]; [now] in minutes only
/// on the class's own day.
TimeProblem? doorClosedProblem(int? start, TimeWindow w, {int? now}) {
  if (start == null) return null;
  if (start < w.earliest || start > w.ends) return TimeProblem.outsideSlot;
  if (now != null && start > now) return TimeProblem.inFuture;
  return null;
}

/// What is wrong with the class-ended time [end], given the door-closed
/// time [start] (entered or on record).
TimeProblem? classEndedProblem(int? end, TimeWindow w, {int? start, int? now}) {
  if (end == null) return null;
  if (end < w.earliest || end > w.latest) return TimeProblem.outsideSlot;
  if (start != null && end <= start) return TimeProblem.beforeStart;
  if (now != null && end > now) return TimeProblem.inFuture;
  return null;
}
