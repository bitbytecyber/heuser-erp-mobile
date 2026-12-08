import 'package:flutter/foundation.dart' show immutable;
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';

/// Where the student is in their day, for the now/next strip.
sealed class DayStatus {
  const DayStatus();
}

/// Nothing on the timetable today (or everything cancelled).
@immutable
final class NoClassesToday extends DayStatus {
  /// Const.
  const NoClassesToday();

  @override
  bool operator ==(Object other) => other is NoClassesToday;

  @override
  int get hashCode => 0;
}

/// A class is on now; [next] is the following one today, if any.
@immutable
final class InClass extends DayStatus {
  /// Creates the status.
  const InClass(this.now, {this.next});

  /// The class in progress.
  final TodayClass now;

  /// The next class today.
  final TodayClass? next;

  @override
  bool operator ==(Object other) =>
      other is InClass && other.now == now && other.next == next;

  @override
  int get hashCode => Object.hash(now, next);
}

/// No class right now; [next] starts later today. [first] when nothing has
/// started yet.
@immutable
final class UpNext extends DayStatus {
  /// Creates the status.
  const UpNext(this.next, {required this.first});

  /// The class coming up.
  final TodayClass next;

  /// Before the first class of the day.
  final bool first;

  @override
  bool operator ==(Object other) =>
      other is UpNext && other.next == next && other.first == first;

  @override
  int get hashCode => Object.hash(next, first);
}

/// Every class today has ended.
@immutable
final class DayDone extends DayStatus {
  /// Const.
  const DayDone();

  @override
  bool operator ==(Object other) => other is DayDone;

  @override
  int get hashCode => 1;
}

/// The strip's state from today's [classes] against the device clock [now].
///
/// Cancelled classes and ones whose times do not parse are skipped. "Now" is
/// a class with `start <= now < end`; "next" is the first starting after
/// [now].
DayStatus dayStatus(List<TodayClass>? classes, DateTime now) {
  final live = [
    for (final c in classes ?? const <TodayClass>[])
      if (!c.cancelled && c.start != null && c.end != null) c,
  ]..sort((a, b) => a.start!.compareTo(b.start!));
  if (live.isEmpty) return const NoClassesToday();
  final current = live
      .where((c) => !now.isBefore(c.start!) && now.isBefore(c.end!))
      .firstOrNull;
  final next = live.where((c) => c.start!.isAfter(now)).firstOrNull;
  if (current != null) return InClass(current, next: next);
  if (next != null) {
    return UpNext(next, first: identical(next, live.first));
  }
  return const DayDone();
}

/// `H:MM` (24-hour, no leading zero) for a wall-clock time.
String clockLabel(DateTime t) =>
    '${t.hour}:${t.minute.toString().padLeft(2, '0')}';

/// When the next class is, for the strip on an empty or finished day.
typedef NextClassLine = ({DateTime start, String subject, bool today});

/// [next] (the payload's `next_class`) as a line, or `null` when there is
/// none or its time does not parse. `today` when it falls on [now]'s date.
NextClassLine? nextClassLine(TodayClass? next, DateTime now) {
  final start = next?.start;
  if (next == null || start == null) return null;
  final sameDay =
      start.year == now.year &&
      start.month == now.month &&
      start.day == now.day;
  return (start: start, subject: next.subject, today: sameDay);
}
