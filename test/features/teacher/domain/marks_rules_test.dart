import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';

import '../teacher_fixtures.dart';

void main() {
  SittingDetail sitting() => SittingDetail.fromJson(teacherMap('sitting'));

  test('the captured sitting: one section is the teacher’s, open', () {
    final s = sitting();
    expect(s.maxMarks, 50);
    expect(openSections(s), {319});
    expect(s.candidates.length, 71);
    expect(canEnter(s.candidates.first, s), isTrue);
  });

  test('a sheet with the HoA, approved or a cancelled sitting is shut', () {
    final s = sitting();
    SittingDetail withSheet(String status) => s.copyWith(
      sections: [
        for (final g in s.sections)
          g.copyWith(sheet: g.mine ? MarkSheetRow(status: status) : null),
      ],
    );
    expect(openSections(withSheet('submitted')), isEmpty);
    expect(openSections(withSheet('approved')), isEmpty);
    expect(openSections(withSheet('returned')), {319});
    expect(openSections(s.copyWith(status: 'cancelled')), isEmpty);
  });

  test('an excused mark is the Head of Academics’ alone', () {
    final s = sitting();
    final c = s.candidates.first.copyWith(state: Score.excused);
    expect(canEnter(c, s), isFalse);
  });

  group('typed: validation as you type', () {
    test('digits up to the maximum', () {
      expect(typed('', '4', 50), '4');
      expect(typed('4', '5', 50), '45');
      expect(typed('45', '5', 50), isNull); // 455 > 50
      expect(typed('5', '0', 50), '50');
      expect(typed('50', '1', 50), isNull);
    });

    test('a leading zero is replaced, one point, two decimals', () {
      expect(typed('0', '7', 50), '7');
      expect(typed('', '.', 50), '0.');
      expect(typed('12', '.', 50), '12.');
      expect(typed('12.', '.', 50), isNull);
      expect(typed('12.5', '0', 50), '12.50');
      expect(typed('12.50', '1', 50), isNull);
      expect(typed('49.9', '9', 50), '49.99');
      expect(typed('50.', '1', 50), isNull);
    });

    test('delete, and an unknown key', () {
      expect(typed('45', 'del', 50), '4');
      expect(typed('', 'del', 50), '');
      expect(typed('4', 'x', 50), isNull);
    });
  });

  test('problems: not a number or above the maximum', () {
    expect(
      problemOf((state: Score.sat, text: '12.'), 50),
      ScoreProblem.notANumber,
    );
    expect(
      problemOf((state: Score.sat, text: '51'), 50),
      ScoreProblem.aboveMax,
    );
    expect(problemOf((state: Score.sat, text: '50'), 50), isNull);
    expect(problemOf((state: Score.zero, text: ''), 50), isNull);
  });

  test('only open rows that differ and are complete are sent', () {
    final s = sitting();
    final [a, b, c, d, ...] = s.candidates;
    final changes = changedScores(s, {
      a.student: (state: Score.sat, text: '45'),
      b.student: (state: Score.zero, text: ''),
      c.student: (state: Score.sat, text: ''), // nothing typed yet
      d.student: (state: Score.sat, text: '7.'), // half typed
    });
    expect(changes, [
      PendingScore(student: a.student, state: Score.sat, marks: 45),
      PendingScore(student: b.student, state: Score.zero),
    ]);
    // Typed back to what the server has: nothing to send.
    final saved = withSaved(s, changes);
    expect(
      changedScores(saved, {a.student: (state: Score.sat, text: '45.0')}),
      isEmpty,
    );
    expect(entryOf(saved.candidates.first), (state: Score.sat, text: '45'));
  });

  test('a section goes to the HoA once every student has a mark', () {
    final s = sitting();
    expect(leftIn(s, 319), 71);
    expect(canSubmit(s, 319), isFalse);
    final all = withSaved(s, [
      for (final c in s.candidates)
        if (c.groupId == 319)
          PendingScore(student: c.student, state: Score.zero),
    ]);
    expect(canSubmit(all, 319), isTrue);
    expect(canSubmit(all, 317), isFalse); // not the teacher's
  });

  test('Next prefers the next row with nothing entered', () {
    final s = sitting();
    final order = s.candidates.take(4).toList();
    final draft = {order[1].student: (state: Score.sat, text: '30')};
    expect(nextStudent(order, order[0].student, draft, s), order[2].student);
    expect(nextStudent(order, order[3].student, draft, s), isNull);
  });

  test('marks read as a teacher says them', () {
    expect(formatMarks(45), '45');
    expect(formatMarks(12.5), '12.5');
    expect(formatMarks(12.25), '12.25');
    expect(
      entryOfScore(const PendingScore(student: 1, state: Score.sat, marks: 9)),
      (state: Score.sat, text: '9'),
    );
  });

  test('Today: sittings to enter and sections returned (captured list)', () {
    final all = MySittings.fromServer(teacherJson('my_assessments')! as List);
    expect([for (final s in sittingsToEnter(all)) s.id], [35]);
    expect(sectionsReturned(all), 1);
    expect(all.rows.first.left, 0);
  });
}
