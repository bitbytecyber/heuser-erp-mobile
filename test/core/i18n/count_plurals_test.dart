import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// Counts read as a person would say them: "1 class", "3 classes".
void main() {
  final t = AppLocale.en.buildSync();

  test('student attendance band', () {
    expect(t.student.ofClasses(n: 1, attended: '1'), '1 of 1 class');
    expect(t.student.ofClasses(n: 3, attended: '2'), '2 of 3 classes');
    expect(t.student.crp.attendedOf(n: 1, attended: '0'), '0 of 1 class');
    expect(t.student.crp.attendedOf(n: 4, attended: '3'), '3 of 4 classes');
  });

  test('teacher today band and register', () {
    expect(t.teacher.today.classesLeft(n: 1), 'of 1 class left');
    expect(t.teacher.today.classesLeft(n: 2), 'of 2 classes left');
    expect(
      t.teacher.today.figureLabel(n: 1, left: 1),
      '1 of 1 class left today',
    );
    expect(
      t.teacher.register.leaveMessage(n: 1),
      "You've marked 1 student since the last send.",
    );
    expect(
      t.teacher.register.leaveMessage(n: 5),
      "You've marked 5 students since the last send.",
    );
  });

  test('teacher student page and subject change', () {
    expect(
      t.teacher.students.overallLine(n: 1, percent: '100', attended: '1'),
      'Overall 100% · 1 of 1 class',
    );
    expect(
      t.teacher.students.overallNotYet(n: 2, attended: '1'),
      'Overall · 1 of 2 classes, not counting yet',
    );
    expect(
      t.teacher.changes.fewSubjects(n: 1),
      startsWith('This student takes 1 subject.'),
    );
    expect(
      t.teacher.changes.fewSubjects(n: 2),
      startsWith('This student takes 2 subjects.'),
    );
  });

  test('staff today figure', () {
    expect(
      t.staffPortal.today.figureLabel(n: 1, inNow: '1'),
      '1 of 1 student is in college now',
    );
    expect(
      t.staffPortal.today.figureLabel(n: 700, inNow: '600'),
      '600 of 700 students are in college now',
    );
  });
}
