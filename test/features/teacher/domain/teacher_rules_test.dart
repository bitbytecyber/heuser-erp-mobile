import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/grade_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/homework_form_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/today_rules.dart';

import '../teacher_fixtures.dart';

void main() {
  test('class labels drop the section teacher', () {
    expect(classLabel('A2 PHY – Abdul Ghani Noor · G1'), 'A2 PHY · G1');
    expect(classLabel('AS PHY – Abdul Ghani Noor'), 'AS PHY');
    expect(classLabel('CRP Medicine'), 'CRP Medicine');
  });

  test('a class maps to the shared timetable shape', () {
    final k = todayClassOf(fixtureWeek().classes.first);
    expect(k.subject, 'A2 PHY · G1');
    expect(k.room, 'R106');
    expect(timetableWeekOf(fixtureWeek()).classes, hasLength(10));
  });

  test('dates', () {
    expect(isoDay(DateTime(2026, 3, 4)), '2026-03-04');
    expect(mondayOf(DateTime(2026, 12, 3)), DateTime(2026, 11, 30));
  });

  test("today's classes, left, held and next (captured home)", () {
    final h = fixtureHome();
    final today = classesToday(h);
    expect(today.map((c) => c.id), [20365, 26865]);
    expect(classesHeld(today), 2);
    expect(classesLeft(today, 8 * 60 + 30), 2);
    expect(classesLeft(today, 13 * 60 + 30), 1);
    expect(classesLeft(today, 22 * 60), 0);
    expect(nextClassAfterToday(h)!.date, '2026-12-03');
  });

  test('registers to take: the ones your_role lets the teacher mark', () {
    final h = fixtureHome();
    expect(registersById(h).keys, unorderedEquals([20365, 26865]));
    expect(registersToTake(h), hasLength(2));
    final readOnly = h.copyWith(
      registers: h.registers!.copyWith(
        sessions: [
          for (final s in h.registers!.sessions) s.copyWith(yourRole: null),
        ],
      ),
    );
    expect(registersById(readOnly), isEmpty);
    final marked = h.copyWith(
      registers: h.registers!.copyWith(
        sessions: [
          for (final s in h.registers!.sessions) s.copyWith(state: 'marked'),
        ],
      ),
    );
    expect(registersById(marked), hasLength(2));
    expect(registersToTake(marked), isEmpty);
    final closed = h.copyWith(
      registers: h.registers!.copyWith(dayStatus: 'closed'),
    );
    expect(registersToTake(closed), isEmpty);
    expect(registersToTake(h.copyWith(registers: null)), isEmpty);
  });

  test("another teacher's classes on the campus's day never count", () {
    // The whole day, with your_role on each: only Abdul's classes today
    // that he may mark.
    final day = fixtureSessionsYourRole();
    expect(day.sessions.length, greaterThan(2));
    final h = fixtureHome().copyWith(registers: day);
    expect(registersById(h).keys, unorderedEquals([20365, 26865]));
  });

  test('homework waiting for marks, most first', () {
    final list = homeworkToMark(fixtureBoard());
    expect(list.map((h) => h.toMark), [38, 28]);
    expect(handInsToMark(fixtureBoard()), 66);
    expect(handInsToMark(null), 0);
  });

  test('marks for a hand-in', () {
    expect(marksProblem('', null), isNull);
    expect(marksProblem('', 20), MarksProblem.required);
    expect(marksProblem('x', 20), MarksProblem.invalid);
    expect(marksProblem('21', 20), MarksProblem.tooHigh);
    expect(marksProblem(' 20 ', 20), isNull);
  });

  test('the set-homework form', () {
    expect(homeworkFormProblems(group: null, title: ' ', maxMarks: '0'), {
      HomeworkFormProblem.group,
      HomeworkFormProblem.title,
      HomeworkFormProblem.maxMarks,
    });
    expect(homeworkFormProblems(group: 1, title: 'A', maxMarks: ''), isEmpty);
    expect(endOfDay(DateTime(2026, 12, 4, 8)), DateTime(2026, 12, 4, 23, 59));
  });
}
