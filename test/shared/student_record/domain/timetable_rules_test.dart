import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';

import '../../../features/student/student_fixtures.dart';

void main() {
  final week = TimetableWeek.fromJson(
    fixtureJson('timetable')! as Map<String, dynamic>,
  ).classes;
  DateTime d(int day) => DateTime(2026, 11, day);

  group('week navigation', () {
    test('mondayOf and shiftWeek', () {
      expect(mondayOf(DateTime(2026, 11, 26, 15, 30)), d(23));
      expect(mondayOf(d(23)), d(23));
      expect(mondayOf(d(29)), d(23)); // Sunday belongs to its week
      expect(shiftWeek(d(23), 1), d(30));
      expect(shiftWeek(d(23), -1), d(16));
      expect(shiftWeek(d(30), 1), DateTime(2026, 12, 7));
    });

    test('teaching days are Monday to Saturday', () {
      expect(teachingDays(d(23)), [d(23), d(24), d(25), d(26), d(27), d(28)]);
    });

    test('opens on today; on Sunday on the coming Monday', () {
      expect(openingDay(DateTime(2026, 11, 25, 9)), (
        monday: d(23),
        day: d(25),
      ));
      expect(openingDay(DateTime(2026, 11, 29, 9)), (
        monday: d(30),
        day: d(30),
      ));
    });

    test('a week change keeps the weekday', () {
      expect(sameWeekday(d(30), d(25)), DateTime(2026, 12, 2));
      expect(sameWeekday(d(30), d(29)), DateTime(2026, 12, 5)); // Sun → Sat
    });
  });

  group('day grouping', () {
    test("a day's classes in start order", () {
      final mon = classesOn(week.reversed.toList(), d(23));
      expect(mon.map((c) => c.subject), [
        'Computer Science',
        'Business Studies',
        'Chemistry',
        'Physics',
      ]);
      expect(classesOn(week, d(28)), isEmpty);
    });

    test('dots: days with a class that is not cancelled', () {
      expect(daysWithClasses(week), {d(23), d(24), d(25), d(26), d(27)});
      final onlyCancelled = [week.first.copyWith(cancelled: true)];
      expect(daysWithClasses(onlyCancelled), isEmpty);
    });

    test('next day with classes this week', () {
      expect(nextDayWithClasses(week, d(23)), d(24));
      expect(nextDayWithClasses(week, d(27)), isNull);
      final midweek = week.where((c) => c.date != '2026-11-24').toList();
      expect(nextDayWithClasses(midweek, d(23)), d(25));
    });
  });

  group('status labels', () {
    const plain = TodayClass(
      date: '2026-11-23',
      startsAt: '10:00:00',
      endsAt: '11:00:00',
    );

    test('a plain class has none', () {
      expect(classLabels(plain), isEmpty);
    });

    test('every flag maps, in a fixed order; only changed is attention', () {
      final all = plain.copyWith(
        cancelled: true,
        changed: true,
        extra: true,
        online: true,
        crp: 'Medicine readiness · Group 1',
        peerLearning: {'title': 'Mechanics', 'teaching': false},
        guidedStudy: true,
      );
      expect(classLabels(all), ClassLabel.values);
      expect(ClassLabel.values.where((l) => l.attention), [ClassLabel.changed]);
    });
  });
}
