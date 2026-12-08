import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';

/// Midnight of [d] (drops the time of day).
DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// The Monday of the week containing [d].
DateTime mondayOf(DateTime d) =>
    dateOnly(d).subtract(Duration(days: d.weekday - DateTime.monday));

/// The Monday [weeks] weeks from [monday] (negative goes back). Built from
/// calendar fields, so a DST change never shifts it off midnight.
DateTime shiftWeek(DateTime monday, int weeks) =>
    DateTime(monday.year, monday.month, monday.day + 7 * weeks);

/// The six teaching days shown, Monday to Saturday.
List<DateTime> teachingDays(DateTime monday) => [
  for (var i = 0; i < 6; i++)
    DateTime(monday.year, monday.month, monday.day + i),
];

/// Where the tab opens: this week on today, or on Sunday the coming week
/// on its Monday.
({DateTime monday, DateTime day}) openingDay(DateTime now) {
  final today = dateOnly(now);
  if (today.weekday == DateTime.sunday) {
    final next = mondayOf(today.add(const Duration(days: 1)));
    return (monday: next, day: next);
  }
  return (monday: mondayOf(today), day: today);
}

/// The day to show after moving to [monday]: the same weekday if it is a
/// teaching day, else that week's Monday.
DateTime sameWeekday(DateTime monday, DateTime from) {
  final i = (from.weekday - DateTime.monday).clamp(0, 5);
  return DateTime(monday.year, monday.month, monday.day + i);
}

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// [classes] on [day], in start order.
List<TodayClass> classesOn(List<TodayClass> classes, DateTime day) {
  final list = [
    for (final c in classes)
      if (c.start != null && _sameDay(c.start!, day)) c,
  ]..sort((a, b) => a.start!.compareTo(b.start!));
  return list;
}

/// Days of the week that have at least one class that is not cancelled
/// (the dots on the day selector).
Set<DateTime> daysWithClasses(List<TodayClass> classes) => {
  for (final c in classes)
    if (!c.cancelled && c.start != null) dateOnly(c.start!),
};

/// The first later day this week (up to Saturday) with a class, for an
/// empty day; `null` when there is none.
DateTime? nextDayWithClasses(List<TodayClass> classes, DateTime day) {
  final days =
      daysWithClasses(classes)
          .where((d) => d.isAfter(dateOnly(day)))
          .where((d) => d.weekday != DateTime.sunday)
          .toList()
        ..sort();
  return days.firstOrNull;
}

/// What a class row says about how it differs from the plain timetable.
enum ClassLabel {
  /// Cancelled (the subject is struck through).
  cancelled,

  /// Moved or changed by hand: the one label in the warning tone.
  changed,

  /// An extra class.
  extra,

  /// Held online.
  online,

  /// A Career Readiness Program class.
  crp,

  /// A Peer Learning class.
  peerLearning,

  /// A Guided Study (support) class.
  guidedStudy;

  /// Whether the label calls for attention (warning tone).
  bool get attention => this == ClassLabel.changed;
}

/// The labels for [c], in a fixed order.
List<ClassLabel> classLabels(TodayClass c) => [
  if (c.cancelled) ClassLabel.cancelled,
  if (c.changed) ClassLabel.changed,
  if (c.extra) ClassLabel.extra,
  if (c.online) ClassLabel.online,
  if (c.crp != null) ClassLabel.crp,
  if (c.peerLearning != null) ClassLabel.peerLearning,
  if (c.guidedStudy) ClassLabel.guidedStudy,
];
