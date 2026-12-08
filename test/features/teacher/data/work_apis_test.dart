import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/discipline_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/exemptions_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/marks_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/peer_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/ptm_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/subject_change_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';

import '../../../helpers/stub_adapter.dart';
import '../teacher_fixtures.dart';

Map<String, dynamic> oneExemption() =>
    ((teacherMap('exemption_list')['exemptions']! as List).first as Map)
        .cast<String, dynamic>();

void main() {
  (Dio, StubAdapter) dio(List<StubReply> replies) {
    final a = StubAdapter(replies);
    return (
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a,
      a,
    );
  }

  test('paths end with a slash', () {
    for (final p in [
      MarksApi.mine,
      MarksApi.sittings,
      MarksApi.options,
      MarksApi.sitting(1),
      MarksApi.marks(1),
      MarksApi.submit(1),
      DisciplineApi.records,
      DisciplineApi.students,
      DisciplineApi.record('x'),
      DisciplineApi.resolve('x'),
      PtmApi.requests,
      PtmApi.self,
      PtmApi.guardians,
      PtmApi.request('x'),
      PtmApi.respond('x'),
      SubjectChangeApi.requests,
      SubjectChangeApi.options,
      SubjectChangeApi.request(1),
      PeerApi.overview,
      PeerApi.approval(1, 'decide'),
      PeerApi.cancelClass(1),
      PeerApi.noShow(1),
      ExemptionsApi.list,
      ExemptionsApi.options,
      ExemptionsApi.students,
      ExemptionsApi.groups,
      ExemptionsApi.preview,
      ExemptionsApi.one(1),
      ExemptionsApi.release(1),
      ExemptionsApi.cancel(1),
      ExemptionsApi.groupStudents(1),
    ]) {
      expect(p.startsWith('api/v1/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
  });

  group('DisciplineApi (captured)', () {
    test('the list, one record, the student picker', () async {
      final (d, a) = dio([
        StubReply(200, teacherJson('discipline_list')),
        StubReply(200, teacherJson('discipline_created')),
        StubReply(200, teacherJson('students_summary')),
      ]);
      final api = DisciplineApi(d);
      final page = (await api.fetchRecords(1)).valueOrNull!;
      expect(page.results.first.studentName, 'Zainab Bukhari');
      expect(a.requests[0].queryParameters['ordering'], '-incident_date');
      final r = (await api.fetchRecord('04d91727-db64-4729-af2d-daba4ef73c1e'))
          .valueOrNull!;
      expect(r.isPublic, isFalse);
      expect(r.reportedByName, 'Abdul Ghani Noor');
      final picks = (await api.searchStudents(1, ' ali ')).valueOrNull!;
      expect(picks, isNotEmpty);
      expect(a.requests[2].queryParameters['search'], 'ali');
    });

    test('create and resolve', () async {
      final (d, a) = dio([
        StubReply(201, teacherJson('discipline_created')),
        StubReply(200, teacherJson('discipline_created')),
      ]);
      final api = DisciplineApi(d);
      await api.create(
        DisciplineDraft(
          student: 2266,
          date: DateTime(2026, 12, 2),
          description: 'x',
        ),
      );
      expect(a.requests[0].method, 'POST');
      expect((a.requests[0].data as Map)['student'], 2266);
      await api.resolveRecord('abc', 'Talked to him');
      expect(a.requests[1].path, 'api/v1/discipline-records/abc/resolve/');
      expect(a.requests[1].data, {'action_taken': 'Talked to him'});
    });

    test('the module switched off', () async {
      final (d, _) = dio([
        const StubReply(503, {
          'code': 'module_disabled',
          'module': 'discipline',
        }),
      ]);
      expect(
        (await DisciplineApi(d).fetchRecords(1)).failureOrNull,
        isA<ModuleDisabled>(),
      );
    });
  });

  group('PtmApi (captured)', () {
    test('list, one request, the teacher, guardians', () async {
      final (d, a) = dio([
        StubReply(200, teacherJson('ptm_list')),
        StubReply(200, teacherJson('ptm_request')),
        StubReply(200, teacherJson('ptm_my_teacher')),
        StubReply(200, teacherJson('ptm_guardians')),
      ]);
      final api = PtmApi(d);
      final page = (await api.fetchRequests(1)).valueOrNull!;
      expect(page.results.single.subject, 'Physics progress');
      final r = (await api.fetchRequest(page.results.single.id)).valueOrNull!;
      expect(r.guardianNames, ['Faris Abbasi']);
      expect(r.status, 'pending');
      expect((await api.fetchSelf()).valueOrNull!.teacher, 70);
      final g = (await api.fetchGuardians(2266)).valueOrNull!;
      expect(g.single.relationship, 'Father');
      expect(a.requests[3].queryParameters, {'student': 2266});
    });

    test('create and respond', () async {
      final (d, a) = dio([
        StubReply(201, teacherJson('ptm_request')),
        StubReply(200, teacherJson('ptm_request')),
      ]);
      final api = PtmApi(d);
      await api.create({'student': 1});
      await api.sendResponse('abc', (
        comment: 'Thursday 10am',
        status: 'closed',
      ));
      expect(a.requests[1].path, 'api/v1/ptm-requests/abc/respond/');
      expect(a.requests[1].data, {
        'admin_comment': 'Thursday 10am',
        'status': 'closed',
      });
    });
  });

  group('SubjectChangeApi (captured)', () {
    test('requests (none yet) and the options for a student', () async {
      final (d, a) = dio([
        StubReply(200, teacherJson('change_requests_empty')),
        StubReply(200, teacherJson('change_options')),
      ]);
      final api = SubjectChangeApi(d);
      expect((await api.fetchRequests(1)).valueOrNull!.requests, isEmpty);
      expect(a.requests[0].queryParameters, {'campus': 1, 'stage': 'all'});
      final o = (await api.fetchOptions(1, 2266)).valueOrNull!;
      expect(o.enrolled, isTrue);
      expect(o.phase, 'late');
      expect(o.held.single.name, 'Physics');
      expect(o.held.single.sections.length, 2);
    });

    test('raise a request as a teacher', () async {
      final (d, a) = dio([
        const StubReply(201, {'id': 5, 'student': 2266, 'stage': 'dean_late'}),
      ]);
      final r = await SubjectChangeApi(d)
          .raise(1, const ChangeDraft(student: 2266, course: 14));
      expect(r.valueOrNull!.stage, 'dean_late');
      expect((a.requests.single.data as Map)['raised_as'], 'teacher');
    });
  });

  group('PeerApi (captured)', () {
    test('the overview and an action', () async {
      final (d, a) = dio([
        StubReply(200, teacherJson('peer_overview')),
        const StubReply(200, {}),
      ]);
      final api = PeerApi(d);
      final o = (await api.fetchOverview(1)).valueOrNull!;
      expect(o.waiting.first.studentName, 'Faris Zaidi');
      expect(o.waiting.first.facts!.band, 'Distinction Track');
      expect(o.classes.first.today, isNotEmpty);
      expect(
        (await api.act(PeerApi.approval(64, 'decide'), {'approve': true})).isOk,
        isTrue,
      );
      expect(a.requests[1].path, 'api/v1/peer-learning/approvals/64/decide/');
    });
  });

  group('ExemptionsApi (captured)', () {
    test('options, the list, students, groups', () async {
      final (d, a) = dio([
        StubReply(200, teacherJson('exemption_options')),
        StubReply(200, teacherJson('exemption_list')),
        StubReply(200, teacherJson('exemption_students')),
        StubReply(200, teacherJson('exemption_groups')),
      ]);
      final api = ExemptionsApi(d);
      final o = (await api.fetchOptions(1)).valueOrNull!;
      expect(o.canIssue, isTrue);
      expect(o.departments.single.categories.length, 7);
      final l = (await api.fetchList(1, 'all')).valueOrNull!;
      final e = l.exemptions.single;
      expect(e.note, 'Mobile 2A test: debate trials');
      expect(e.students.length, 2);
      expect(e.canManage, isTrue);
      expect(a.requests[1].queryParameters, {'campus': 1, 'status': 'all'});
      final s = (await api.searchStudents(1, 'ah')).valueOrNull!;
      expect(s.first.student, 2122);
      final g = (await api.searchGroups(1, 'bio')).valueOrNull!;
      expect(g.first.subject, 'Biology');
    });

    test('preview counts the classes; create, release and cancel', () async {
      final (d, a) = dio([
        const StubReply(200, {
          'students': [
            {
              'student': 1,
              'classes': [
                {'session': 5},
                {'session': 6},
              ],
            },
          ],
          'blocked': [
            {'student': 2, 'name': 'B', 'reason': 'On leave'},
          ],
          'clashes': <Object>[],
        }),
        StubReply(201, oneExemption()),
        StubReply(200, oneExemption()),
        StubReply(200, oneExemption()),
      ]);
      final api = ExemptionsApi(d);
      final draft = ExemptionDraft(
        department: 3,
        category: 19,
        note: 'n',
        date: DateTime(2026, 12, 2),
        startsAt: 600,
        endsAt: 660,
        students: const [ExemptStudent(student: 1)],
      );
      final p = (await api.previewOf(1, draft)).valueOrNull!;
      expect(p.classes, 2);
      expect(p.blocked.single.reason, 'On leave');
      expect((a.requests[0].data as Map)['starts_at'], '10:00');
      await api.create(1, draft);
      expect((a.requests[1].data as Map)['department'], 3);
      await api.releaseStudents(5, [2460]);
      expect(a.requests[2].data, {
        'students': [2460],
      });
      await api.cancelOne(5);
      expect(a.requests[3].path, 'api/v1/academic-ops/exemptions/5/cancel/');
    });
  });
}
