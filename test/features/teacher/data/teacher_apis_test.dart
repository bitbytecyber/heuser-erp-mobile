import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/register_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_homework_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_students_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';

import '../../../helpers/stub_adapter.dart';
import '../teacher_fixtures.dart';

void main() {
  (Dio, StubAdapter) dio(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    return (
      Dio(BaseOptions(baseUrl: 'https://api.test/'))
        ..httpClientAdapter = adapter,
      adapter,
    );
  }

  test('paths end with a slash', () {
    for (final p in [
      TeachingApi.campuses,
      TeachingApi.week,
      TeachingApi.home,
      RegisterApi.register(5),
      RegisterApi.mark(5),
      TeacherHomeworkApi.homework,
      TeacherHomeworkApi.detail('x'),
      TeacherHomeworkApi.grade('y'),
      TeacherStudentsApi.search,
      TeacherStudentsApi.profile(3),
      TeacherStudentsApi.standing(3),
    ]) {
      expect(p.startsWith('api/v1/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
  });

  group('TeachingApi', () {
    test('campuses → the context (captured)', () async {
      final (d, a) = dio([StubReply(200, teacherJson('campuses'))]);
      final c = (await TeachingApi(d).fetchContext()).valueOrNull!;
      expect(a.requests.single.path, 'api/v1/campuses/');
      expect(c.yearId, 2);
    });

    test('no campus is notFound', () async {
      final (d, _) = dio([
        const StubReply(200, {
          'ok': true,
          'data': {'results': <Object>[]},
        }),
      ]);
      expect(
        (await TeachingApi(d).fetchContext()).failureOrNull,
        isA<NotFound>(),
      );
    });

    test('the week by any day in it (captured)', () async {
      final (d, a) = dio([StubReply(200, teacherJson('my_week'))]);
      final w = (await TeachingApi(d).fetchWeek(DateTime(2026, 12, 2)))
          .valueOrNull!;
      expect(a.requests.single.path, 'api/v1/my-teaching/week/');
      expect(a.requests.single.queryParameters, {'week': '2026-12-02'});
      expect(w.classes, hasLength(10));
    });

    test('Today in one read (captured home)', () async {
      final (d, a) = dio([StubReply(200, teacherJson('home'))]);
      final h = (await TeachingApi(
        d,
      ).fetchHome(DateTime(2026, 12, 2), fixtureContext())).valueOrNull!;
      expect(a.requests.single.path, 'api/v1/my-teaching/home/');
      expect(a.requests.single.queryParameters, {'date': '2026-12-02'});
      expect(h.day, '2026-12-02');
      expect(h.context, fixtureContext());
      expect(h.classes, hasLength(2));
      expect(h.nextClass!.id, 20385);
      expect(h.registers!.sessions.map((s) => s.yourRole), [
        'marker',
        'marker',
      ]);
      expect(h.homework!.homework, hasLength(2));
      expect(h.questions!.open, 0);
    });

    test('no marking role: registers, homework, questions left out', () async {
      final (d, _) = dio([
        const StubReply(200, {'date': '2026-12-02', 'classes': <Object>[]}),
      ]);
      final h = (await TeachingApi(
        d,
      ).fetchHome(DateTime(2026, 12, 2), fixtureContext())).valueOrNull!;
      expect(h.registers, isNull);
      expect(h.homework, isNull);
      expect(h.questions, isNull);
      expect(h.nextClass, isNull);
    });

    test('a failure is a Failure', () async {
      final (d, _) = dio([const StubReply(500)]);
      expect(
        (await TeachingApi(
          d,
        ).fetchHome(DateTime(2026, 12, 2), fixtureContext())).failureOrNull,
        isA<Server>(),
      );
    });
  });

  group('RegisterApi', () {
    test('GETs a register (captured)', () async {
      final (d, a) = dio([StubReply(200, teacherJson('register_exemption'))]);
      final r = (await RegisterApi(d).fetchRegister(23685)).valueOrNull!;
      expect(
        a.requests.single.path,
        'api/v1/academic-ops/sessions/23685/register/',
      );
      expect(r.students, isNotEmpty);
    });

    test('POSTs only the marks given, and the times when set', () async {
      final (d, a) = dio([
        const StubReply(200, {
          'changed': 2,
          'state': 'partial',
          'open_bunk_flags': 0,
        }),
      ]);
      final r = await RegisterApi(d).markSession(
        const PendingMarks(
          session: 9,
          marks: [
            PendingMark(student: 1, state: MarkState.present),
            PendingMark(student: 2, state: MarkState.late),
          ],
          actualStart: '08:05',
        ),
      );
      final req = a.requests.single;
      expect(
        (req.method, req.path),
        ('POST', 'api/v1/academic-ops/sessions/9/mark/'),
      );
      expect(req.data, {
        'marks': [
          {'student': 1, 'state': 'present'},
          {'student': 2, 'state': 'late'},
        ],
        'actual_start': '08:05',
      });
      expect(r.valueOrNull!.changed, 2);
    });

    test('a rule break is a validation failure with its sentence', () async {
      final (d, _) = dio([
        const StubReply(400, {
          'code': 'day_closed',
          'detail': 'This day is closed.',
          'details': <String, Object>{},
        }),
      ]);
      final f = (await RegisterApi(
        d,
      ).markSession(const PendingMarks(session: 1))).failureOrNull;
      expect(f, isA<Validation>());
      final v = f! as Validation;
      expect(v.code, 'day_closed');
      expect(v.message, 'This day is closed.');
    });

    test(
      'a lost connection is a connectivity failure, never retried',
      () async {
        final (d, a) = dio([
          const StubReply.fail(DioExceptionType.connectionError),
        ]);
        final f = (await RegisterApi(
          d,
        ).markSession(const PendingMarks(session: 1))).failureOrNull;
        expect(f!.isTransient, isTrue);
        expect(a.requests, hasLength(1));
      },
    );
  });

  group('TeacherHomeworkApi', () {
    test('the board for a year (captured, not enveloped)', () async {
      final (d, a) = dio([StubReply(200, teacherJson('homework_board'))]);
      final b = (await TeacherHomeworkApi(d).fetchBoard(2)).valueOrNull!;
      expect(a.requests.single.queryParameters, {'academic_year': 2});
      expect(b.homework, hasLength(4));
    });

    test('one piece with its hand-ins (captured)', () async {
      final (d, a) = dio([StubReply(200, teacherJson('homework_detail'))]);
      final h = (await TeacherHomeworkApi(d).fetchDetail('abc')).valueOrNull!;
      expect(a.requests.single.path, 'api/v1/homework/abc/');
      expect(h.submissions, hasLength(61));
    });

    test('sets homework as multipart with repeated attachments', () async {
      final board = teacherMap('homework_board');
      final row = (board['homework'] as List<dynamic>).first;
      final (d, a) = dio([StubReply(201, row)]);
      final due = DateTime.utc(2026, 12, 4, 18, 59);
      final r = await TeacherHomeworkApi(d).create((
        group: 398,
        title: 'Worksheet 4',
        description: 'Questions 1–5',
        type: 'homework',
        due: due,
        maxMarks: 20,
        files: const [],
      ));
      final req = a.requests.single;
      expect((req.method, req.path), ('POST', 'api/v1/homework/'));
      final form = req.data as FormData;
      expect(Map.fromEntries(form.fields), {
        'group': '398',
        'title': 'Worksheet 4',
        'description': 'Questions 1–5',
        'assignment_type': 'homework',
        'due_date': '2026-12-04T18:59:00.000Z',
        'max_marks': '20',
      });
      expect(req.sendTimeout, const Duration(seconds: 60));
      expect(r.valueOrNull!.title, isNotEmpty);
    });

    test('marks a hand-in; an error keeps its code', () async {
      final (d, a) = dio([
        const StubReply(200, {
          'id': 's1',
          'status': 'graded',
          'marks_obtained': 17,
          'feedback': 'Good',
        }),
        const StubReply(400, {
          'code': 'MARKS_EXCEED_MAX',
          'detail': 'Marks obtained (30) exceed max marks (20).',
        }),
      ]);
      final api = TeacherHomeworkApi(d);
      final ok = await api.gradeSubmission('s1', marks: 17, feedback: 'Good');
      expect(a.requests.first.path, 'api/v1/homework/submissions/s1/grade/');
      expect(a.requests.first.data, {'marks_obtained': 17, 'feedback': 'Good'});
      expect(ok.valueOrNull!.marksObtained, 17);
      final bad = await api.gradeSubmission('s1', marks: 30, feedback: '');
      expect((bad.failureOrNull! as Validation).code, 'MARKS_EXCEED_MAX');
    });
  });

  group('TeacherStudentsApi', () {
    test('search on the campus (captured, a bare list)', () async {
      final (d, a) = dio([StubReply(200, teacherJson('student_search'))]);
      final hits = (await TeacherStudentsApi(
        d,
      ).searchStudents(campus: 1, query: 'ali')).valueOrNull!;
      expect(a.requests.single.queryParameters, {'campus': 1, 'q': 'ali'});
      expect(hits.first.fullName, 'Ali Hashmi');
    });

    test("a student's record (captured)", () async {
      final (d, a) = dio([StubReply(200, teacherJson('student_360'))]);
      final s = (await TeacherStudentsApi(d).fetchStudent(1825)).valueOrNull!;
      expect(a.requests.single.path, 'api/v1/students/1825/360/');
      expect(s.guardians, hasLength(1));
    });

    test("a taught student's attendance standing (captured)", () async {
      final (d, a) = dio([StubReply(200, teacherJson('standing_taught'))]);
      final s = (await TeacherStudentsApi(d).fetchStanding(1825)).valueOrNull!;
      expect(
        a.requests.single.path,
        'api/v1/academic-ops/students/1825/attendance/standing/',
      );
      expect(s.overall.attended, 252);
      expect(s.subjects, hasLength(3));
    });
  });
}
