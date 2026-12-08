import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';

/// A Ward's homework split for the Guardian: still to hand in (soonest
/// deadline first, no deadline last) and done (newest first).
(List<WardAssignment>, List<WardAssignment>) splitHomework(WardHomework h) {
  bool open(WardAssignment a) => a.status == 'pending' || a.status == 'late';
  final todo =
      [
        for (final a in h.items)
          if (open(a)) a,
      ]..sort((a, b) {
        final x = a.due;
        final y = b.due;
        if (x == null && y == null) return 0;
        if (x == null) return 1;
        if (y == null) return -1;
        return x.compareTo(y);
      });
  final done = [
    for (final a in h.items)
      if (!open(a)) a,
  ]..sort((a, b) => (b.assignedDate ?? '').compareTo(a.assignedDate ?? ''));
  return (todo, done);
}

/// Past its deadline at [now] and not handed in.
bool isOverdue(WardAssignment a, DateTime now) {
  final due = a.due;
  return due != null && due.isBefore(now) && a.status == 'pending';
}
