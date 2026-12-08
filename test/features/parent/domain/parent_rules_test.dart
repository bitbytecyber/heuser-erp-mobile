import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/parent_categories.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/student_categories.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_today.dart';
import 'package:heuser_erp_mobile/features/parent/domain/attention.dart';
import 'package:heuser_erp_mobile/features/parent/domain/day_rules.dart';
import 'package:heuser_erp_mobile/features/parent/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';

import '../parent_fixtures.dart';

void main() {
  group('pickWard', () {
    test('keeps the remembered Ward while it is listed, else the first', () {
      final wards = wardsFixture();
      expect(pickWard(wards, 1427)!.id, 1427);
      expect(pickWard(wards, 999)!.id, wards.first.id);
      expect(pickWard(wards, null)!.id, wards.first.id);
      expect(pickWard(const [], 1427), isNull);
    });

    test('first names and access', () {
      expect(zain().firstName, 'Zain');
      expect(zain().canAct, isTrue);
      expect(zainLeft().canAct, isFalse);
      expect(wardInitials('Minahil Rizvi'), 'MR');
      expect(wardInitials('  '), '?');
    });
  });

  group('attentionFor', () {
    test('documents due first, then meetings, then leave waiting', () {
      final items = attentionFor(zainHome(), canAct: true);
      expect(items.map((i) => i.runtimeType), [
        DocumentsDue,
        MeetingComing,
        LeaveWaiting,
      ]);
      expect(
        (items.first as DocumentsDue).absence.documentsDueBy,
        '2026-12-03',
      );
    });

    test('a read-only Ward is never asked for documents', () {
      final items = attentionFor(zainHome(), canAct: false);
      expect(items.whereType<DocumentsDue>(), isEmpty);
      expect(items.whereType<MeetingComing>(), hasLength(1));
    });

    test('nothing waiting is an empty list', () {
      expect(attentionFor(minahilHome(), canAct: true), isEmpty);
    });
  });

  group('day rules', () {
    test('splits trips into today and coming up', () {
      const today = WardToday(
        date: '2026-12-02',
        trips: [
          CollegeTrip(date: '2026-12-09', department: 'Sports'),
          CollegeTrip(date: '2026-12-02', department: 'Science'),
          CollegeTrip(date: '2026-12-01', department: 'Old'),
        ],
      );
      final (now, later) = splitTrips(today);
      expect(now.single.department, 'Science');
      expect(later.single.department, 'Sports');
    });

    test('gate exit and clock text', () {
      expect(gateExit(const GateTimes()), isNull);
      expect(
        gateExit(const GateTimes(outAt: '2026-12-01T14:08:00+05:00')),
        DateTime.parse('2026-12-01T14:08:00+05:00').toLocal(),
      );
      expect(hhmmOf('09:30:00'), '09:30');
      expect(hhmmOf('9'), '9');
    });
  });

  group('homework', () {
    test('to hand in soonest first, the rest newest first', () {
      final (todo, done) = splitHomework(homeworkFixture());
      expect(todo, isNotEmpty);
      for (var i = 1; i < todo.length; i++) {
        final a = todo[i - 1].due;
        final b = todo[i].due;
        if (a != null && b != null) expect(a.isAfter(b), isFalse);
      }
      expect(todo.length + done.length, homeworkFixture().items.length);
    });

    test('overdue only while pending and past the deadline', () {
      const a = WardAssignment(id: 'x', dueDate: '2026-12-01T10:00:00Z');
      expect(isOverdue(a, DateTime.utc(2026, 12, 2)), isTrue);
      expect(isOverdue(a, DateTime.utc(2026, 11, 30)), isFalse);
      expect(
        isOverdue(a.copyWith(status: 'submitted'), DateTime.utc(2026, 12, 2)),
        isFalse,
      );
      expect(a.copyWith(dueDateEnabled: false).due, isNull);
    });
  });

  test('a parent sees "not attended", drawn as a missed class', () {
    expect(markKind('not_attended'), MarkKind.notAttended);
    expect(isMissed(MarkKind.notAttended), isTrue);
  });

  group('parent notification categories', () {
    NotificationCategory c(String key, {bool locked = false}) =>
        NotificationCategory(
          id: key.hashCode,
          key: key,
          label: key,
          allowUserDisable: !locked,
        );

    test('the Ward first; staff and student-only keys left out', () {
      final sections = parentSections([
        c('announcement.general'),
        c('parent.status_banner', locked: true),
        c('hr.notice'),
        c('academics.my_work'),
        c('finance.challan_due_soon'),
        c('parent.schedule_change_planned'),
      ]);
      expect(sections.map((s) => s.$1), [
        PrefSection.ward,
        PrefSection.classes,
        PrefSection.college,
        PrefSection.money,
      ]);
      expect(sections.first.$2.single.key, 'parent.status_banner');
    });

    test('a locked parent.* category is required by policy', () {
      expect(isPolicyCategory(c('parent.leave', locked: true)), isTrue);
      expect(isPolicyCategory(c('parent.leave')), isFalse);
      expect(
        isPolicyCategory(c('announcement.emergency', locked: true)),
        isFalse,
      );
    });
  });
}
