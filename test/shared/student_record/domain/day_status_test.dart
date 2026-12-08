import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/day_status.dart';

import '../../../features/student/student_fixtures.dart';

void main() {
  // Mon 23 Nov 2026: Islamic Studies 10–11, Biology 11–12, Law 13–14,
  // English 15–16.
  final classes = homeFixture('home_weekday').classes!;
  DateTime at(int h, [int m = 0]) => DateTime(2026, 11, 23, h, m);
  String subject(TodayClass k) => k.subject;

  test('no classes (null, empty or all cancelled)', () {
    expect(dayStatus(null, at(9)), const NoClassesToday());
    expect(dayStatus(const [], at(9)), const NoClassesToday());
    final cancelled = [for (final c in classes) c.copyWith(cancelled: true)];
    expect(dayStatus(cancelled, at(9)), const NoClassesToday());
  });

  test('before the first class', () {
    final s = dayStatus(classes, at(7, 48)) as UpNext;
    expect((subject(s.next), s.first), ('Islamic Studies', true));
  });

  test('during a class, with the next one', () {
    final s = dayStatus(classes, at(10, 30)) as InClass;
    expect(subject(s.now), 'Islamic Studies');
    expect(subject(s.next!), 'Biology');
  });

  test('a class starting now is on; one ending now is over', () {
    final s = dayStatus(classes, at(11)) as InClass;
    expect(subject(s.now), 'Biology');
  });

  test('between classes', () {
    final s = dayStatus(classes, at(12, 15)) as UpNext;
    expect((subject(s.next), s.first), ('Law', false));
  });

  test('the last class has no next', () {
    final s = dayStatus(classes, at(15, 30)) as InClass;
    expect((subject(s.now), s.next), ('English', null));
  });

  test('after the last class', () {
    expect(dayStatus(classes, at(16)), const DayDone());
  });

  test('cancelled classes are skipped', () {
    final list = [classes[0].copyWith(cancelled: true), ...classes.skip(1)];
    final s = dayStatus(list, at(10, 30)) as UpNext;
    expect((subject(s.next), s.first), ('Biology', true));
  });

  test('order does not matter; unparsable times are ignored', () {
    final list = [
      classes[2],
      classes[0].copyWith(startsAt: 'soon'),
      classes[1],
    ];
    final s = dayStatus(list, at(9)) as UpNext;
    expect(subject(s.next), 'Biology');
  });

  test('statuses compare by value', () {
    expect(dayStatus(classes, at(10, 5)), dayStatus(classes, at(10, 6)));
    expect(
      dayStatus(classes, at(9)).hashCode,
      dayStatus(classes, at(9, 30)).hashCode,
    );
    expect(const DayDone().hashCode, isNot(const NoClassesToday().hashCode));
    expect(InClass(classes[0]).hashCode, InClass(classes[0]).hashCode);
  });

  test('clock label is H:MM, 24-hour', () {
    expect(clockLabel(DateTime(2026, 1, 1, 7, 8)), '7:08');
    expect(clockLabel(DateTime(2026, 1, 1, 13)), '13:00');
  });

  group('nextClassLine', () {
    final next = homeFixture('home_flagged').nextClass;

    test('the next class with its day', () {
      final n = nextClassLine(next, DateTime(2026, 11, 29, 9))!;
      expect(n.start, DateTime(2026, 11, 30, 10));
      expect(n.subject, 'Computer Science');
      expect(n.today, isFalse);
    });

    test('today when the dates match', () {
      expect(nextClassLine(next, DateTime(2026, 11, 30, 7))!.today, isTrue);
    });

    test('none, or an unparsable time', () {
      expect(nextClassLine(null, DateTime(2026, 11, 29)), isNull);
      expect(
        nextClassLine(next!.copyWith(startsAt: '?'), DateTime(2026, 11, 29)),
        isNull,
      );
    });
  });
}
