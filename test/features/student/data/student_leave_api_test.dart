import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/leave_rules.dart';

import '../../../helpers/stub_adapter.dart';
import '../student_fixtures.dart';

void main() {
  (StudentApi, StubAdapter) api(StubReply reply) {
    final adapter = StubAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (StudentApi(dio), adapter);
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(StudentApi.leave, 'api/v1/student-portal/leave/');
    expect(
      StudentApi.withdrawLeave(5),
      'api/v1/student-portal/leave/5/withdraw/',
    );
    expect(StudentApi.counselling, 'api/v1/student-portal/counselling/');
    expect(
      StudentApi.answerCommitment(3, accept: true),
      'api/v1/student-portal/commitments/3/accept/',
    );
    expect(
      StudentApi.answerCommitment(3, accept: false),
      'api/v1/student-portal/commitments/3/reject/',
    );
  });

  test('leave: the captured requests and absences parse', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('leave')));
    final l = value(await a.fetchLeave());
    expect(adapter.requests.single.path, StudentApi.leave);
    expect(l.leave.map((r) => r.status).toSet(), {
      LeaveStatus.pending,
      LeaveStatus.approved,
      LeaveStatus.declined,
      LeaveStatus.withdrawn,
    });
    final covers = l.leave.singleWhere((r) => r.coversAssessment);
    expect((covers.startDate, covers.canWithdraw), ('2026-12-04', true));
    expect(l.leave.where((r) => r.via == 'parent_email'), hasLength(1));
    expect(
      l.absences.map((a) => a.decision),
      containsAll(['Treated as leave', 'Uninformed absence stands']),
    );
    expect(leaveFixture('leave_empty').leave, isEmpty);
  });

  test(
    'ask for leave: a multipart POST with the fields and the document',
    () async {
      final (a, adapter) = api(StubReply(201, fixtureJson('leave_created')));
      final row = value(
        await a.submitLeave(
          start: DateTime(2026, 12, 21),
          end: DateTime(2026, 12, 21),
          reason: 'Passport office appointment.',
          filePath: 'test/fixtures/student/id_card_barcode.png',
          fileName: 'note.png',
        ),
      );
      final req = adapter.requests.single;
      expect((req.method, req.path), ('POST', StudentApi.leave));
      final form = req.data as FormData;
      expect(Map.fromEntries(form.fields), {
        'start_date': '2026-12-21',
        'end_date': '2026-12-21',
        'reason': 'Passport office appointment.',
      });
      expect(form.files.single.key, 'document');
      expect(form.files.single.value.filename, 'note.png');
      expect(
        (row.id, row.status, row.canWithdraw),
        (11, LeaveStatus.pending, true),
      );
    },
  );

  test('without a document there is no file part', () async {
    final (a, adapter) = api(StubReply(201, fixtureJson('leave_created')));
    await a.submitLeave(
      start: DateTime(2026, 12, 21),
      end: DateTime(2026, 12, 22),
      reason: 'x',
    );
    expect((adapter.requests.single.data as FormData).files, isEmpty);
  });

  test('a refusal becomes field errors with the server wording', () async {
    final (a, _) = api(StubReply(400, fixtureJson('leave_error_past_date')));
    final f = (await a.submitLeave(
      start: DateTime(2026, 11, 20),
      end: DateTime(2026, 11, 20),
      reason: 'x',
    )).failureOrNull!;
    expect(f, isA<Validation>());
    expect((f as Validation).code, 'past_date');
    expect(leaveFieldErrors(f)['start_date'], startsWith('Leave is asked for'));
    final (b, _) = api(StubReply(400, fixtureJson('leave_error_overlap')));
    final o = (await b.submitLeave(
      start: DateTime(2026, 12, 9),
      end: DateTime(2026, 12, 10),
      reason: 'x',
    )).failureOrNull!;
    expect(leaveFieldErrors(o), {
      '': 'There is already a leave request covering some of these days.',
    });
  });

  test(
    'withdraw: POST, the withdrawn row; already decided is a failure',
    () async {
      final (a, adapter) = api(StubReply(200, fixtureJson('leave_withdrawn')));
      final row = value(await a.withdraw(10));
      expect(
        (adapter.requests.single.method, adapter.requests.single.path),
        ('POST', StudentApi.withdrawLeave(10)),
      );
      expect(row.status, LeaveStatus.withdrawn);
      final (b, _) = api(
        StubReply(400, fixtureJson('leave_error_already_decided')),
      );
      final f = (await b.withdraw(10)).failureOrNull;
      expect((f! as Validation).code, 'already_decided');
    },
  );

  test('counselling: the captured sessions and commitments parse', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('counselling')));
    final c = value(await a.fetchCounselling());
    expect(adapter.requests.single.path, StudentApi.counselling);
    expect(c.counsellor, 'Imran Siddiqui');
    expect(c.upcoming.single.topic, 'University shortlist');
    expect(c.past.first.studentNote, startsWith('We agreed'));
    expect(
      c.commitments.where((x) => x.status == CommitmentStatus.awaiting),
      hasLength(3),
    );
    expect(
      c.commitments.where((x) => x.status == CommitmentStatus.accepted),
      hasLength(3),
    );
    final from = c.commitments.first.sessionInfo!;
    expect(
      (from.typeLabel, from.topic, from.heldOn),
      ('Academic', 'Business Studies attendance', '2026-11-27'),
    );
    // Older cached payloads have no session_info.
    expect(Commitment.fromJson(const {'id': 1}).sessionInfo, isNull);
    expect(counsellingFixture('counselling_empty').upcoming, isEmpty);
  });

  test('answer: accept sends no body; reject sends the reason', () async {
    final accepted =
        (fixtureJson('counselling')! as Map)['commitments'] as List;
    final (a, adapter) = api(StubReply(200, accepted.first));
    await a.answer(6, accept: true);
    expect(
      adapter.requests.single.path,
      StudentApi.answerCommitment(6, accept: true),
    );
    expect(adapter.requests.single.data, <String, Object?>{});
    final (b, rejects) = api(StubReply(200, accepted.first));
    await b.answer(5, accept: false, reason: 'Clashes with football.');
    expect(rejects.requests.single.data, {'reason': 'Clashes with football.'});
  });

  test('answer: 409 answered keeps its detail', () async {
    final (a, _) = api(
      StubReply(409, fixtureJson('commitment_error_answered')),
    );
    final f = (await a.answer(6, accept: true)).failureOrNull;
    expect(
      f,
      const Failure.conflict(
        message: 'This commitment is no longer waiting for your answer.',
      ),
    );
  });
}
