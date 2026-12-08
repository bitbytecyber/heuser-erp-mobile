import 'package:heuser_erp_mobile/features/teacher/data/models/my_week.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ops_session.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';

/// The teacher's classes on [TeacherHome.day], in start order.
List<MyClass> classesToday(TeacherHome home) => [
  for (final c in home.classes)
    if (c.date == home.day) c,
]..sort((a, b) => a.startsAt.compareTo(b.startsAt));

/// The first class after [TeacherHome.day] this week, if any.
MyClass? nextClassAfterToday(TeacherHome home) => home.nextClass;

/// Classes not cancelled and not over at [now] (minutes after midnight).
int classesLeft(List<MyClass> today, int now) =>
    today.where((c) => !c.cancelled && (minutesOf(c.endsAt) ?? 0) > now).length;

/// Classes not cancelled.
int classesHeld(List<MyClass> today) => today.where((c) => !c.cancelled).length;

/// The registers of the teacher's own classes today that they may mark
/// (`your_role` set: on the rota, or the ADM), by class.
Map<int, OpsSession> registersById(TeacherHome home) {
  final mine = {for (final c in home.classes) c.id};
  return {
    for (final s in home.registers?.sessions ?? const <OpsSession>[])
      if (mine.contains(s.id) && s.canMark) s.id: s,
  };
}

/// Those of [registersById] not yet fully marked (not cancelled), while the
/// day is open, in start order.
List<OpsSession> registersToTake(TeacherHome home) {
  final day = home.registers;
  if (day == null || day.dayStatus == 'closed') return const [];
  return [
    for (final s in registersById(home).values)
      if (!s.isCancelled && !s.isMarked) s,
  ]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
}

/// Homework with hand-ins waiting for marks, most waiting first.
List<TeacherHomework> homeworkToMark(HomeworkBoard? board) => [
  for (final h in board?.homework ?? const <TeacherHomework>[])
    if (h.toMark > 0) h,
]..sort((a, b) => b.toMark.compareTo(a.toMark));

/// Hand-ins waiting for marks across [board].
int handInsToMark(HomeworkBoard? board) =>
    homeworkToMark(board).fold(0, (n, h) => n + h.toMark);
