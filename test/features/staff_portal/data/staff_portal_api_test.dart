import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/datasources/staff_portal_api.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../staff_portal_fixtures.dart';

void main() {
  (StaffPortalApi, PathAdapter) api(Map<String, StubReply> replies) {
    final a = PathAdapter(replies);
    final d = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = a;
    return (StaffPortalApi(d), a);
  }

  test('paths end with a slash', () {
    for (final p in [
      StaffPortalApi.home,
      StaffPortalApi.board,
      StaffPortalApi.approvals,
      StaffPortalApi.tutorFacts('1'),
      StaffPortalApi.decideLeave('1'),
      StaffPortalApi.decideTutor('1'),
      StaffPortalApi.decideAppeal('1'),
      StaffPortalApi.decideStaffLeave('u', approve: true),
      StaffPortalApi.decideStaffLeave('u', approve: false),
      StaffPortalApi.decideOffer('1'),
      StaffPortalApi.holdOffer('1'),
      StaffPortalApi.decidePlan(1, '2'),
      StaffPortalApi.decideRejection('1'),
      StaffPortalApi.decideInterviewer('1'),
      StaffPortalApi.search,
      StaffPortalApi.profile(1),
      StaffPortalApi.standing(1),
    ]) {
      expect(p.startsWith('api/v1/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
  });

  test('reads parse the captured bodies', () async {
    final (c, a) = api({
      StaffPortalApi.home: StubReply(200, staffPortalJson('home_hoa')),
      StaffPortalApi.board: StubReply(200, staffPortalJson('board_absent')),
      StaffPortalApi.approvals: StubReply(
        200,
        staffPortalJson('approvals_hoa'),
      ),
      StaffPortalApi.tutorFacts('63'): StubReply(
        200,
        staffPortalJson('tutor_facts'),
      ),
      StaffPortalApi.search: StubReply(200, staffPortalJson('search')),
      StaffPortalApi.profile(2823): StubReply(
        200,
        staffPortalJson('student_360'),
      ),
      StaffPortalApi.standing(2823): StubReply(
        200,
        staffPortalJson('standing'),
      ),
    });
    final home = (await c.fetchHome()).valueOrNull!;
    expect(home.campus.name, 'Heuser College');
    expect(home.board!.totals.strength, 1415);
    expect(home.board!.groups.map((g) => g.label), ['A2 Level', 'AS Level']);
    expect(home.register!.classes, 99);
    expect(home.approvals.counts, {'leave': 2, 'tutor': 2, 'crp_appeal': 1});
    expect(home.admissions, isNull);

    final rows = (await c.fetchBoard(
      campus: 1,
      bucket: 'absent',
      group: 'p16',
    )).valueOrNull!;
    expect(rows, hasLength(5));
    expect(a.requests.last.queryParameters, {
      'campus': 1,
      'bucket': 'absent',
      'group': 'p16',
    });
    await c.fetchBoard(campus: null, bucket: 'in');
    expect(a.requests.last.queryParameters, {'bucket': 'in'});

    final inbox = (await c.fetchApprovals()).valueOrNull!;
    expect(inbox.items.map((i) => i.kind).toSet(), {
      ApprovalKind.leave,
      ApprovalKind.tutor,
      ApprovalKind.crpAppeal,
    });
    final appeal = inbox.items.firstWhere(
      (i) => i.kind == ApprovalKind.crpAppeal,
    );
    expect(appeal.group, 'Medicine readiness · Group 1');
    expect((await c.fetchTutorFacts('63')).valueOrNull!.band, 'Satisfactory');

    final found = (await c.searchStudents('rizvi')).valueOrNull!;
    expect(found.first.fullName, contains('Rizvi'));
    expect(a.requests.last.queryParameters['search'], 'rizvi');

    final s = (await c.fetchStudent(2823)).valueOrNull!;
    expect((s.fullName, s.guardians.single.relation), ('Ali Rizvi', 'Father'));
    expect(s.discipline, isNull); // not shown to the Head of Academics
    expect(s.fees!.outstanding, 0);
    expect(
      a.requests.last.queryParameters['sections'],
      StaffPortalApi.profileSections,
    );
    expect((await c.fetchStanding(2823)).valueOrNull!.overall, isNotNull);
  });

  test('each kind is decided at its own endpoint with its own words', () async {
    final (c, a) = api({
      'POST ${StaffPortalApi.decideLeave('16')}': const StubReply(200),
      'POST ${StaffPortalApi.decideTutor('63')}': const StubReply(200),
      'POST ${StaffPortalApi.decideAppeal('5')}': const StubReply(200),
      'POST ${StaffPortalApi.decideStaffLeave('u', approve: true)}':
          const StubReply(200),
      'POST ${StaffPortalApi.decideStaffLeave('v', approve: false)}':
          const StubReply(409, {'code': 'short', 'detail': 'Balance short'}),
    });
    const yes = ApprovalDecision(approve: true, note: 'ok');
    ApprovalItem item(ApprovalKind k, String id) =>
        ApprovalItem(kind: k, id: id);
    await c.decide(item(ApprovalKind.leave, '16'), yes);
    expect(a.requests.last.data, {'approve': true, 'note': 'ok'});
    await c.decide(item(ApprovalKind.tutor, '63'), yes);
    expect(a.requests.last.data, {'approve': true, 'note': 'ok'});
    await c.decide(item(ApprovalKind.crpAppeal, '5'), yes);
    expect(a.requests.last.data, {'uphold': true, 'decision': 'ok'});
    await c.decide(
      item(ApprovalKind.staffLeave, 'u'),
      const ApprovalDecision(approve: true, force: true),
    );
    expect(a.requests.last.data, {'note': '', 'force': true});
    final refused = await c.decide(
      item(ApprovalKind.staffLeave, 'v'),
      const ApprovalDecision(approve: false),
    );
    expect(refused.failureOrNull, isA<Conflict>());
  });

  test("admissions are decided at the web's intake endpoints", () async {
    final (c, a) = api({
      'POST ${StaffPortalApi.decideOffer('7')}': const StubReply(200),
      'POST ${StaffPortalApi.holdOffer('7')}': const StubReply(200),
      'POST ${StaffPortalApi.decidePlan(7, '3')}': const StubReply(200),
      'POST ${StaffPortalApi.decideRejection('41')}': const StubReply(200),
      'POST ${StaffPortalApi.decideInterviewer('15')}': const StubReply(200),
      'POST ${StaffPortalApi.decideInterviewer('16')}': const StubReply(503, {
        'code': 'module_disabled',
        'detail': 'Admissions are off.',
      }),
    });
    const offer = ApprovalItem(kind: ApprovalKind.admOffer, id: '7');
    await c.decide(offer, const ApprovalDecision(approve: true));
    expect(a.requests.last.path, endsWith('intake/offers/7/decide/'));
    expect(a.requests.last.data, {'decision': 'approve', 'note': ''});
    await c.decide(
      offer,
      const ApprovalDecision(approve: false, note: 'Check the slip'),
    );
    expect(a.requests.last.path, endsWith('intake/offers/7/hold/'));
    expect(a.requests.last.data, {'note': 'Check the slip'});
    await c.decide(
      const ApprovalItem(kind: ApprovalKind.admPlan, id: '3', offer: 7),
      const ApprovalDecision(approve: false),
    );
    expect(a.requests.last.path, endsWith('intake/offers/7/plans/3/decide/'));
    expect(a.requests.last.data, {'approve': false, 'note': ''});
    await c.decide(
      const ApprovalItem(kind: ApprovalKind.admRejection, id: '41'),
      const ApprovalDecision(approve: true, note: 'Agreed'),
    );
    expect(
      a.requests.last.path,
      endsWith('intake/applications/41/decide-rejection/'),
    );
    expect(a.requests.last.data, {'confirm': true, 'note': 'Agreed'});
    await c.decide(
      const ApprovalItem(kind: ApprovalKind.admInterviewer, id: '15'),
      const ApprovalDecision(approve: true),
    );
    expect(a.requests.last.path, endsWith('intake/interviewers/15/decide/'));
    expect(a.requests.last.data, {'approve': true, 'note': ''});
    final off = await c.decide(
      const ApprovalItem(kind: ApprovalKind.admInterviewer, id: '16'),
      const ApprovalDecision(approve: false),
    );
    expect(off.failureOrNull, isA<ModuleDisabled>());
  });

  test('a refused standing is a failure, not a crash', () async {
    final (c, _) = api({
      StaffPortalApi.standing(2823): StubReply(
        403,
        staffPortalJson('standing_forbidden'),
      ),
    });
    expect((await c.fetchStanding(2823)).failureOrNull, isA<Forbidden>());
  });
}
