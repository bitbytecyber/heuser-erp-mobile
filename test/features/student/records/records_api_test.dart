import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/appeals_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/overview_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/subject_change_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';

import '../../../helpers/stub_adapter.dart';
import '../records_fixtures.dart';

void main() {
  (Dio, StubAdapter) dio(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    return (
      Dio(BaseOptions(baseUrl: 'https://api.test/'))
        ..httpClientAdapter = adapter,
      adapter,
    );
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(OverviewApi.overview, 'api/v1/student-portal/overview/');
    expect(OverviewApi.profile, 'api/v1/me/profile/');
    expect(AppealsApi.appeals, 'api/v1/student-portal/appeals/');
    expect(SubjectChangeApi.changes, 'api/v1/student-portal/changes/');
    expect(
      SubjectChangeApi.withdraw(31),
      'api/v1/student-portal/changes/31/withdraw/',
    );
    expect(
      SubjectChangeApi.appeal(31),
      'api/v1/student-portal/changes/31/appeal/',
    );
    expect(
      StudentApi.probationLetter(7),
      'api/v1/student-portal/probation/7/letter/',
    );
  });

  test('overview: who, the year and subjects; no Restriction', () async {
    final (d, adapter) = dio([StubReply(200, recordsJson('overview'))]);
    final o = value(await OverviewApi(d).fetchOverview());
    expect(adapter.requests.single.path, OverviewApi.overview);
    expect((o.student.name, o.student.stdId), ('Zainab Bukhari', '2026000010'));
    expect(
      (o.program, o.year, o.campus),
      ('AS Level', '2026-27', 'Heuser College'),
    );
    expect(o.subjects.map((s) => s.name), [
      'Accounting',
      'Chemistry',
      'Computer Science',
      'Media Studies',
    ]);
    expect(o.subjects.first.teacher, 'Adeel Paperwala');
    expect(o.restricted, isFalse);
  });

  test('overview under a suspension carries it', () async {
    final o = overviewFixture('overview_suspended');
    expect((o.suspended, o.restricted), (true, true));
    expect(o.suspension!['reason'], contains('gate pass'));
  });

  test('profile: the contact details from me/profile/', () async {
    final (d, adapter) = dio([StubReply(200, recordsJson('me_profile'))]);
    final c = value(await OverviewApi(d).fetchContact());
    expect(adapter.requests.single.path, OverviewApi.profile);
    expect(c.email, 'student.2026000010@heuser.test');
    expect(c.phone, '+923214567890');
    expect(c.address, contains('Islamabad'));
    expect(
      (c.emergencyContact, c.emergencyRelation),
      ('+923009876543', 'Mother'),
    );
  });

  test('appeals: what can be appealed and the appeals on file', () async {
    final (d, _) = dio([StubReply(200, recordsJson('appeals'))]);
    final a = value(await AppealsApi(d).fetch());
    final flag = a.appealable.single;
    expect((flag.kind, flag.id, flag.inTime), ('flag', 827, true));
    expect(flag.filingDeadline, '2026-12-01');
    expect(flag.authorityLabel, 'Dean');
    expect(a.appeals.map((x) => x.status), [
      AppealStatus.open,
      AppealStatus.allowed,
    ]);
    expect(a.appeals.first.filedVia, 'office');
    expect(a.appeals.first.decisionDue, '2026-12-03');
  });

  test(
    'filing POSTs kind, id and grounds; a refusal is the server text',
    () async {
      final (d, adapter) = dio([
        StubReply(201, recordsJson('appeal_filed')),
        StubReply(400, recordsJson('appeal_error_already')),
      ]);
      final api = AppealsApi(d);
      final row = value(
        await api.file(kind: 'flag', id: 827, grounds: 'I was at the final.'),
      );
      final req = adapter.requests.single;
      expect((req.method, req.path), ('POST', AppealsApi.appeals));
      expect(req.data, {
        'kind': 'flag',
        'id': 827,
        'grounds': 'I was at the final.',
      });
      expect((row.status, row.decisionDue), (AppealStatus.open, '2026-12-07'));
      final again = await api.file(kind: 'flag', id: 827, grounds: 'Again.');
      final f = again.failureOrNull! as Validation;
      expect(f.message, 'An appeal against this decision is already on file.');
    },
  );

  test('changes: the window, the choices and the requests', () async {
    final (d, _) = dio([StubReply(200, recordsJson('changes'))]);
    final c = value(await SubjectChangeApi(d).fetch());
    final o = c.options;
    expect(
      (o.enrolled, o.phase, o.count, o.openRequest),
      (true, 'open', 4, 31),
    );
    expect(o.window!.decisionOn, '2026-12-08');
    expect(
      o.held.firstWhere((h) => h.name == 'Chemistry').sections.map((s) => s.id),
      [15, 17],
    );
    expect(o.addable, hasLength(14));
    final open = c.requests.first;
    expect((open.stage, open.live, open.canAppeal), ('gate2', true, false));
    expect(open.studentStatus, 'With Academics — decision on 08 December');
    expect(c.requests.last.live, isFalse);
  });

  test('submit, withdraw and appeal POST to their paths', () async {
    final (d, adapter) = dio([
      StubReply(201, recordsJson('change_created')),
      StubReply(200, recordsJson('change_withdrawn')),
      StubReply(400, recordsJson('change_error_appeal')),
    ]);
    final api = SubjectChangeApi(d);
    const draft = ChangeDraft(
      category: ChangeCategory.transition,
      dropCourse: 13,
      addCourse: 15,
      addCourse2: 16,
      reason: ' Psychology at university. ',
    );
    final created = value(await api.submit(draft));
    expect(adapter.requests[0].data, {
      'category': 'transition',
      'drop_course': 13,
      'add_course': 15,
      'add_course_2': 16,
      'to_group': null,
      'reason': 'Psychology at university.',
    });
    expect(created.category, 'transition');
    final w = value(await api.withdrawRequest(31));
    expect(adapter.requests[1].path, SubjectChangeApi.withdraw(31));
    expect(w.stage, 'withdrawn');
    final ap = await api.appealRefusal(31, 'Please');
    expect(adapter.requests[2].path, SubjectChangeApi.appeal(31));
    expect(adapter.requests[2].data, {'text': 'Please'});
    expect(
      (ap.failureOrNull! as Validation).message,
      'Only a refusal can be appealed.',
    );
  });

  test('issued requests: approved, refused (can appeal), appealed', () {
    final approved = changesFixture('changes_approved').requests.first;
    expect((approved.outcome, approved.rule), ('approved', '§22'));
    expect(approved.placedGroup, isNotNull);
    final refused = changesFixture('changes_refused').requests.first;
    expect((refused.outcome, refused.canAppeal), ('refused', true));
    final appealed = changesFixture('changes_appealed').requests.first;
    expect(appealed.appeal!.outcome, 'dismissed');
    expect(appealed.canAppeal, isFalse);
  });

  test('the probation letter comes back as bytes', () async {
    final (d, adapter) = dio([
      const StubReply(200, {'pdf': 'bytes'}),
    ]);
    final bytes = value(await StudentApi(d).fetchProbationLetter(7));
    expect(adapter.requests.single.path, StudentApi.probationLetter(7));
    expect(adapter.requests.single.responseType, ResponseType.bytes);
    expect(bytes, isNotEmpty);
  });

  test('a letter under a Restriction is a 403 with the code', () async {
    final (d, _) = dio([StubReply(403, recordsJson('letter_restricted'))]);
    final r = await StudentApi(d).fetchProbationLetter(7);
    expect(r.failureOrNull, isA<Forbidden>());
  });
}
