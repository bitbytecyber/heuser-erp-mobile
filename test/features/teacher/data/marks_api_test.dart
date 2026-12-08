import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/marks_api.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';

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

  group('MarksApi (captured)', () {
    test('my assessments on the campus', () async {
      final (d, a) = dio([StubReply(200, teacherJson('my_assessments'))]);
      final r = (await MarksApi(d).fetchMine(1)).valueOrNull!;
      expect(a.requests.single.path, 'api/v1/my-teaching/assessments/');
      expect(a.requests.single.queryParameters, {'campus': 1});
      expect(r.rows.first.title, 'AS Physics — November test');
      expect(r.rows.map((s) => s.id), contains(35));
    });

    test('one sitting with its candidates', () async {
      final (d, _) = dio([StubReply(200, teacherJson('sitting'))]);
      final s = (await MarksApi(d).fetchSitting(35)).valueOrNull!;
      expect(s.may('assess_mark.enter_own'), isTrue);
      expect(s.sections.where((g) => g.mine).single.id, 319);
      expect(s.candidates.length, 71);
    });

    test('a sitting after the app sent marks (captured)', () async {
      final (d, _) = dio([StubReply(200, teacherJson('sitting_after_save'))]);
      final s = (await MarksApi(d).fetchSitting(35)).valueOrNull!;
      expect(s.candidates.where((c) => c.state == 'sat').length, 2);
      expect(s.candidates.where((c) => c.state == 'zero').length, 1);
    });

    test('marks are POSTed as rows; the answer is counted', () async {
      final (d, a) = dio([
        const StubReply(200, {'entered': 2, 'changed': 1}),
      ]);
      final r = await MarksApi(d).sendMarks(
        const PendingScores(
          assessment: 35,
          rows: [PendingScore(student: 1, state: 'sat', marks: 4)],
        ),
      );
      expect(r.valueOrNull, (entered: 2, changed: 1));
      expect(a.requests.single.method, 'POST');
      expect(
        a.requests.single.path,
        'api/v1/assessment-ops/assessments/35/marks/',
      );
      expect(a.requests.single.data, {
        'rows': [
          {'student': 1, 'state': 'sat', 'marks': 4.0},
        ],
      });
    });

    test('a rule refusal is a validation failure naming the student', () async {
      final (d, _) = dio([
        const StubReply(400, {
          'code': 'sheet_submitted',
          'detail': 'With the HoA',
          'details': {'student': 7},
        }),
      ]);
      final f = (await MarksApi(
        d,
      ).sendMarks(const PendingScores(assessment: 1))).failureOrNull;
      expect(f, isA<Validation>());
      expect((f! as Validation).details?['student'], 7);
    });

    test('submit a section, options and declare a quiz', () async {
      final (d, a) = dio([
        const StubReply(200, {'ok': true}),
        StubReply(200, teacherJson('assess_options')),
        const StubReply(201, {'id': 99}),
      ]);
      final api = MarksApi(d);
      expect((await api.submitSection(35, 319)).isOk, isTrue);
      expect(a.requests[0].data, {'group': 319});
      final o = (await api.fetchOptions(1)).valueOrNull!;
      expect(o.quiz!.code, 'QUIZ');
      expect(o.subjects.single.sections.length, 2);
      final id = await api.declare(
        QuizDraft(
          course: 14,
          groups: const {319},
          cycle: 4,
          date: DateTime(2026, 12, 5),
          maxMarks: '10',
        ),
      );
      expect(id.valueOrNull, 99);
      expect(a.requests[2].path, 'api/v1/assessment-ops/assessments/');
    });
  });
}
