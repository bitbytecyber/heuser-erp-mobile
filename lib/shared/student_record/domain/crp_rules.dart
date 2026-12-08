import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:intl/intl.dart';

/// "Wed 14:00–15:00 · Lab-Computing": one weekly time of a CRP group.
String slotLabel(CrpSlot s) {
  // 2024-01-01 was a Monday.
  final day = DateFormat('EEE').format(DateTime(2024, 1, 1 + s.weekday));
  final time = '${_hm(s.startsAt)}–${_hm(s.endsAt)}';
  final room = s.roomName?.trim() ?? '';
  return room.isEmpty ? '$day $time' : '$day $time · $room';
}

String _hm(String hms) => hms.length >= 5 ? hms.substring(0, 5) : hms;

/// A place the student still holds (a seat held for payment, or active).
bool isLivePlace(CrpPlace p) => p.status == 'held' || p.status == 'active';

/// The student may leave [p] themselves (the server's `can_leave`: before
/// the group's second class).
bool canLeavePlace(CrpPlace p) => isLivePlace(p) && p.canLeave;

/// [p] is live but past the point of leaving: only a CRP Head can end it.
bool leaveClosed(CrpPlace p) => isLivePlace(p) && !p.canLeave;

/// Whether the student can still appeal [p]'s withdrawal on [today]: not
/// appealed, not reinstated, and the deadline (inclusive) not passed.
bool canAppeal(CrpPlace p, DateTime today) {
  final w = p.withdrawal;
  if (w == null || w.appeal != null || w.reinstatedOn != null) return false;
  final by = DateTime.tryParse(w.appealBy ?? '');
  if (by == null) return false;
  final day = DateTime(today.year, today.month, today.day);
  return !day.isAfter(by);
}

/// Why a join is refused, for the sheet's wording around the server's own
/// sentence.
enum CrpRefusal {
  /// A clash with a class the student must attend (named in the detail).
  clash,

  /// The group is full.
  full,

  /// Sign-up isn't open.
  windowClosed,

  /// Anything else (already in it, withdrawn this year, …).
  other,
}

/// The refusal kind for a check's `code`; `null` when the join is allowed.
CrpRefusal? refusalOf(CrpCheck c) {
  if (c.allowed) return null;
  return switch (c.code) {
    'clash' => CrpRefusal.clash,
    'full' => CrpRefusal.full,
    'window_closed' => CrpRefusal.windowClosed,
    _ => CrpRefusal.other,
  };
}

/// Places in the order they matter: live first, then withdrawals that can
/// still be appealed, then the rest; the server's order within each.
List<CrpPlace> placesInOrder(List<CrpPlace> all, DateTime today) {
  int rank(CrpPlace p) => isLivePlace(p)
      ? 0
      : canAppeal(p, today)
      ? 1
      : 2;
  final indexed = [for (final (i, p) in all.indexed) (i, p)]
    ..sort((a, b) {
      final r = rank(a.$2).compareTo(rank(b.$2));
      return r != 0 ? r : a.$1.compareTo(b.$1);
    });
  return [for (final (_, p) in indexed) p];
}
