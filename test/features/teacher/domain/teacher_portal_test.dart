import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/pref_audience.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/student_categories.dart';

void main() {
  test('a teacher (captured abilities shape) holds the Teacher portal', () {
    final a = Abilities.fromJson(const {
      'roles': [
        {'slug': 'teacher', 'portal': 'teacher'},
      ],
      'capabilities': [
        {'key': 'dashboard.view_teacher'},
        {'key': 'my_section.view'},
      ],
      'portals': {
        'default_portal_code': 'admin',
        'routes': [
          {'portal_code': 'admin'},
          {'portal_code': 'teacher'},
        ],
      },
    });
    expect(a.portals, [Portal.teacher]);
    expect(a.portal, Portal.teacher);
    expect(const Abilities(portalCodes: ['parent', 'teacher']).portals, [
      Portal.parent,
      Portal.teacher,
    ]);
  });

  NotificationCategory cat(String key) =>
      NotificationCategory(id: 0, key: key, label: key);

  test("a teacher's categories: classes first, guardian keys left out", () {
    final sections = sectionsFor(PrefAudience.teacher, [
      cat('announcement.general'),
      cat('academics.exemptions'),
      cat('parent.leave'),
      cat('assignment_query.raised'),
      cat('hr.notice'),
      cat('discipline.incident_section_staff'),
    ]);
    expect(sections.map((s) => s.$1), [
      PrefSection.teaching,
      PrefSection.students,
      PrefSection.college,
      PrefSection.staff,
    ]);
    expect(sections.first.$2.map((c) => c.key), [
      'academics.exemptions',
      'assignment_query.raised',
    ]);
    expect(
      sectionsFor(PrefAudience.parent, [cat('parent.leave')]),
      hasLength(1),
    );
    expect(sectionsFor(PrefAudience.student, [cat('parent.leave')]), isEmpty);
  });
}
