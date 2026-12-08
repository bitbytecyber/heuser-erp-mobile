import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/outbox_flush.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';

void main() {
  final today = DateTime(2026, 12, 2, 10);

  test('a quiz is declared before the day, for the teacher’s sections', () {
    const empty = QuizDraft();
    expect(empty.problems(today), QuizProblem.values.toSet());
    final ok = QuizDraft(
      course: 14,
      groups: const {319, 318},
      cycle: 4,
      date: DateTime(2026, 12, 3),
      maxMarks: '20',
      title: ' Kinematics ',
    );
    expect(ok.problems(today), isEmpty);
    expect(ok.copyWith(date: DateTime(2026, 12, 2)).problems(today), {
      QuizProblem.date,
    });
    expect(ok.copyWith(maxMarks: '0').problems(today), {QuizProblem.maxMarks});
    expect(ok.body(), {
      'instrument': 'QUIZ',
      'cycle': 4,
      'course': 14,
      'groups': [318, 319],
      'date': '2026-12-03',
      'max_marks': '20',
      'title': 'Kinematics',
    });
  });

  test(
    'a discipline record: student, a date not after today, what happened',
    () {
      final d = DisciplineDraft(date: today);
      expect(d.problems(today), {
        DisciplineProblem.student,
        DisciplineProblem.description,
      });
      final full = d.copyWith(
        student: 5,
        description: ' Left early ',
        points: 'x',
      );
      expect(full.problems(today), {DisciplineProblem.points});
      expect(
        full.copyWith(date: DateTime(2026, 12, 3)).problems(today),
        contains(DisciplineProblem.date),
      );
      final body = full.copyWith(points: '2', visibility: 'public').body();
      expect(body['incident_date'], '2026-12-02');
      expect(body['description'], 'Left early');
      expect(body['points'], 2);
      expect(body['visibility'], 'public');
      expect(body.containsKey('action_taken'), isFalse);
      expect(disciplineCategories, contains('behavior'));
    },
  );

  test('a meeting invitation names the teacher and the guardians', () {
    const d = MeetingDraft();
    expect(d.problems, MeetingProblem.values.toSet());
    final full = d.copyWith(
      student: 2266,
      guardians: {9, 2},
      subject: ' Physics ',
      message: 'Progress',
      at: DateTime.utc(2026, 12, 5, 9),
    );
    expect(full.problems, isEmpty);
    final b = full.body(
      campus: 1,
      year: 2,
      teacher: 70,
      name: 'A',
      email: 'a@x',
    );
    expect(b['guardians'], [2, 9]);
    expect(b['teacher'], 70);
    expect(b['subject'], 'Physics');
    expect(b['ptm_time'], '2026-12-05T09:00:00.000Z');
  });

  test('a subject change: drop a subject or move section', () {
    const d = ChangeDraft(student: 1, course: 14);
    expect(d.problems, isEmpty);
    expect(d.body(1)['drop_course'], 14);
    expect(d.body(1)['raised_as'], 'teacher');
    final move = d.copyWith(category: 'teacher');
    expect(move.problems, {ChangeProblem.section});
    expect(move.copyWith(toGroup: 317).body(1)['to_group'], 317);
    expect(move.copyWith(toGroup: 317).body(1)['drop_course'], isNull);
    expect(const ChangeDraft().problems, {
      ChangeProblem.student,
      ChangeProblem.subject,
    });
  });

  test('an exemption: reason, note, a day from today, a window, students', () {
    final d = ExemptionDraft(date: today, startsAt: 600, endsAt: 660);
    expect(d.problems(today), {
      ExemptionProblem.reason,
      ExemptionProblem.note,
      ExemptionProblem.students,
    });
    final full = d.copyWith(
      department: 3,
      category: 19,
      note: ' Debate ',
      students: const [ExemptStudent(student: 7)],
      offCampus: true,
    );
    expect(full.problems(today), isEmpty);
    expect(full.copyWith(endsAt: 600).problems(today), {
      ExemptionProblem.window,
    });
    expect(full.copyWith(date: DateTime(2026, 12)).problems(today), {
      ExemptionProblem.date,
    });
    expect(full.body(1), {
      'campus': 1,
      'date': '2026-12-02',
      'starts_at': '10:00',
      'ends_at': '11:00',
      'students': [7],
      'department': 3,
      'category': 19,
      'note': 'Debate',
      'off_campus': true,
      'acknowledge_clashes': false,
    });
  });

  test('a refusal kept on an outbox entry is the server’s words', () {
    expect(
      refusalText(const Failure.validation(code: 'c', message: 'No.')),
      'No.',
    );
    expect(refusalText(const Failure.validation(code: 'c')), 'c');
    expect(
      refusalText(const Failure.forbidden(message: 'Not yours')),
      'Not yours',
    );
    expect(refusalText(const Failure.notFound()), 'not_found');
    expect(refusalText(const Failure.conflict()), 'conflict');
    expect(refusalText(const Failure.unknown()), isNotEmpty);
  });

  test('a marks submission body', () {
    const p = PendingScores(
      assessment: 35,
      rows: [
        PendingScore(student: 1, state: 'sat', marks: 45),
        PendingScore(student: 2, state: 'zero'),
      ],
    );
    expect(p.body(), {
      'rows': [
        {'student': 1, 'state': 'sat', 'marks': 45.0},
        {'student': 2, 'state': 'zero', 'marks': null},
      ],
    });
    expect(PendingScores.fromJson(p.toJson()), p);
  });
}
