import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';

import '../staff_portal_fixtures.dart';

Abilities _of(String who) =>
    Abilities.fromJson(staffPortalMap('abilities_$who'));

void main() {
  test('the Head of Academics and gate staff get the Staff portal', () {
    expect(_of('academics').portals, [Portal.staff]);
    expect(_of('academics').portal, Portal.staff);
    expect(_of('gate').portals, [Portal.staff]);
  });

  test('a teacher who is also admissions staff holds both portals', () {
    final a = _of('hussham');
    expect(a.portals, [Portal.teacher, Portal.staff]);
    expect(a.portal, Portal.staff, reason: "the server's default (admin)");
  });

  test('a teacher who only interviews keeps the Teacher portal alone', () {
    final a = _of('abdul');
    expect(a.portalCodes, contains('admin'));
    expect(a.isOfficeStaff, isFalse);
    expect(a.portals, [Portal.teacher]);
    expect(a.portal, Portal.teacher);
  });

  test('an admin-portal role without a Staff capability opens nothing', () {
    const marker = Abilities(
      capabilities: {'att_day.view', 'att_session.view'},
      portalCodes: ['admin'],
      defaultPortalCode: 'admin',
    );
    expect(marker.portals, isEmpty);
    expect(marker.portal, Portal.none);
    expect(_of('am').portals, [Portal.staff]);
  });

  test('a Staff capability without an office role opens nothing', () {
    const odd = Abilities(capabilities: {'att_gate.view'});
    expect(odd.isOfficeStaff, isFalse);
    expect(const Abilities(isSuperuser: true).isOfficeStaff, isTrue);
  });
}
