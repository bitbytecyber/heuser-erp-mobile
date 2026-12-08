import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/preference_matrix.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/quiet_hours.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/student_categories.dart';

import 'prefs_fixtures.dart';

void main() {
  group('preference matrix (port of preference-matrix.ts)', () {
    final general = category('announcement.general'); // in_app ws push email
    final emergency = category('announcement.emergency'); // locked
    final dueSoon = category('library.due_soon'); // in_app ws only

    test('defaults: offered channels on, the rest off and not editable', () {
      final cells = cellsFor(dueSoon, const []);
      expect(
        [for (final c in cells) (c.enabled, c.offered, c.editable)],
        [(true, true, true), (false, false, false), (false, false, false)],
      );
    });

    test('a locked category is always on and never editable', () {
      final cells = cellsFor(emergency, [
        const PreferenceRow(
          categoryKey: 'announcement.emergency',
          transport: 'push',
          enabled: false,
        ),
      ]);
      expect(cells[1].enabled, isTrue);
      expect(cells.every((c) => c.locked && !c.editable), isTrue);
      expect(cells[2].enabled, isFalse, reason: 'email is not offered');
      expect(
        rowsToWrite(emergency, PrefTransport.push, enabled: false),
        isEmpty,
      );
    });

    test('order: category row, then the global row, then defaults', () {
      const global = PreferenceRow(transport: 'push', enabled: false);
      expect(resolveEnabled(general, 'push', [global]), isFalse);
      expect(
        resolveEnabled(general, 'push', [
          global,
          const PreferenceRow(
            categoryKey: 'announcement.general',
            transport: 'push',
            enabled: true,
          ),
        ]),
        isTrue,
      );
      expect(resolveEnabled(general, 'push', const []), isTrue);
      expect(resolveEnabled(dueSoon, 'push', const []), isFalse);
    });

    test('the captured rows: general email is off', () {
      final rows = preferencesFixture();
      expect(cellFor(general, PrefTransport.email, rows).enabled, isFalse);
      expect(cellFor(general, PrefTransport.push, rows).enabled, isTrue);
      // A saved push row for a category not sent by push still shows off.
      expect(cellFor(dueSoon, PrefTransport.push, rows).enabled, isFalse);
    });

    test('empty defaults mean in_app + websocket', () {
      const bare = NotificationCategory(id: 1, key: 'x', label: 'X');
      expect(offeredOn(bare, 'in_app'), isTrue);
      expect(offeredOn(bare, 'websocket'), isTrue);
      expect(offeredOn(bare, 'push'), isFalse);
    });

    test('"In the app" writes in_app and websocket together', () {
      expect(rowsToWrite(general, PrefTransport.inApp, enabled: false), const [
        PreferenceRow(
          categoryKey: 'announcement.general',
          transport: 'in_app',
          enabled: false,
        ),
        PreferenceRow(
          categoryKey: 'announcement.general',
          transport: 'websocket',
          enabled: false,
        ),
      ]);
      expect(rowsToWrite(dueSoon, PrefTransport.email, enabled: true), isEmpty);
    });

    test('upsert replaces by (category, transport) and keeps the rest', () {
      final rows = upsertRows(preferencesFixture(), const [
        PreferenceRow(
          categoryKey: 'announcement.general',
          transport: 'email',
          enabled: true,
        ),
      ]);
      expect(rows, hasLength(2));
      expect(rows.last.enabled, isTrue);
    });
  });

  group('student allow-list', () {
    test('staff and guardian categories are left out', () {
      for (final key in [
        'hr.notice',
        'support.ticket_created',
        'attendance.staff_check_in',
        'assessment.marks_entry_pending',
        'intake.approval',
        'parent.leave',
        'attendance.absence',
        'finance.challan_published',
        'academics.my_work',
      ]) {
        expect(studentSectionOf(key), isNull, reason: key);
      }
      expect(studentSectionOf('support.ticket_resolved'), PrefSection.helpdesk);
      expect(studentSectionOf('announcement.emergency'), PrefSection.college);
    });

    test('every allowed key exists on the server', () {
      final live = categoriesFixture().map((c) => c.key).toSet();
      expect(live.containsAll(studentCategoryKeys.keys), isTrue);
    });

    test('sections in order, categories in list order, inactive dropped', () {
      final all = [...categoriesFixture()]
          .map(
            (c) => c.key == 'library.overdue' ? c.copyWith(isActive: false) : c,
          )
          .toList();
      final s = studentSections(all);
      expect(s.map((x) => x.$1), [
        PrefSection.college,
        PrefSection.classes,
        PrefSection.wellbeing,
        PrefSection.library,
        PrefSection.helpdesk,
      ]);
      expect(s.first.$2.map((c) => c.key), [
        'announcement.general',
        'announcement.emergency',
        'communication.direct_message',
      ]);
      expect(s[3].$2.map((c) => c.key), [
        'library.due_soon',
        'library.due_date_changed',
      ]);
    });
  });

  group('quiet hours', () {
    test('parse and format the backend clock', () {
      expect(parseClock('22:00:00'), (hour: 22, minute: 0));
      expect(parseClock('7:05'), (hour: 7, minute: 5));
      expect(parseClock(null), isNull);
      expect(parseClock('25:00'), isNull);
      expect(parseClock('nope'), isNull);
      expect(clockString((hour: 7, minute: 5)), '07:05:00');
    });

    test('switching on fills 22:00–07:00 once; off keeps the times', () {
      final on = withQuietHours(const NotificationSettings(), on: true);
      expect((on.quietHoursStart, on.quietHoursEnd), ('22:00:00', '07:00:00'));
      final off = withQuietHours(
        on.copyWith(quietHoursStart: '23:00:00'),
        on: false,
      );
      expect((off.quietHoursEnabled, off.quietHoursStart), (false, '23:00:00'));
      expect(withQuietHours(off, on: true).quietHoursStart, '23:00:00');
    });
  });
}
