import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/student_filter.dart';

import '../counselling_fixtures.dart';

void main() {
  final now = DateTime(2026, 12, 2, 10);

  group('SessionDraft (counselling.py rules)', () {
    test('log: a student and a day from the last 30, not one to come', () {
      const empty = SessionDraft(mode: SessionMode.log);
      expect(empty.problems(now), {
        SessionProblem.student,
        SessionProblem.heldOn,
      });
      final ok = empty.copyWith(student: 1, heldOn: DateTime(2026, 11, 2));
      expect(ok.problems(now), isEmpty);
      expect(ok.copyWith(heldOn: DateTime(2026, 11)).problems(now), {
        SessionProblem.heldOn,
      });
      expect(ok.copyWith(heldOn: DateTime(2026, 12, 3)).problems(now), {
        SessionProblem.heldOn,
      });
    });

    test('log body keeps the two notes apart; Wellness keeps neither', () {
      final d = SessionDraft(
        mode: SessionMode.log,
        student: 2266,
        heldOn: DateTime(2026, 12, 2),
        followUpOn: DateTime(2026, 12, 16),
        topic: ' Check-in ',
        studentNote: ' Read ',
        privateNote: ' Worried ',
      );
      expect(d.body(1), {
        'campus': 1,
        'student': 2266,
        'session_type': 'academic',
        'status': 'held',
        'held_on': '2026-12-02',
        'topic': 'Check-in',
        'student_note': 'Read',
        'private_note': 'Worried',
        'follow_up_on': '2026-12-16',
      });
      final w = d.copyWith(kind: 'wellness');
      expect(w.isWellness, isTrue);
      expect((w.body(1)['student_note'], w.body(1)['private_note']), ('', ''));
    });

    test('propose: a time still to come, 5 minutes to 4 hours', () {
      final d = SessionDraft(
        mode: SessionMode.propose,
        student: 1,
        day: DateTime(2026, 12, 3),
        hour: 9,
        minute: 0,
      );
      expect(d.problems(now), isEmpty);
      expect(d.copyWith(day: DateTime(2026, 12, 2), hour: 8).problems(now), {
        SessionProblem.scheduledAt,
      });
      expect(d.copyWith(hour: null).problems(now), {
        SessionProblem.scheduledAt,
      });
      expect(d.copyWith(duration: '4').problems(now), {
        SessionProblem.duration,
      });
      expect(d.copyWith(duration: '241').problems(now), {
        SessionProblem.duration,
      });
      expect(d.copyWith(duration: 'x').problems(now), {
        SessionProblem.duration,
      });
      final b = d.copyWith(acknowledgeClash: true, place: ' R2 ').body(1);
      expect(b['status'], 'proposed');
      expect(
        b['scheduled_at'],
        DateTime(2026, 12, 3, 9).toUtc().toIso8601String(),
      );
      expect(
        (b['duration_minutes'], b['place'], b['acknowledge_clash']),
        (30, 'R2', true),
      );
    });

    test('hold: the day may be left to the server; notes as on a log', () {
      const d = SessionDraft(mode: SessionMode.hold, studentNote: 'n');
      expect(d.problems(now), isEmpty);
      expect(d.body(0), {
        'student_note': 'n',
        'private_note': '',
        'follow_up_on': null,
      });
      expect(
        d.copyWith(heldOn: DateTime(2026, 12, 2)).body(0)['held_on'],
        '2026-12-02',
      );
    });
  });

  test('CommitmentDraft: what, a due day from today, the consequence', () {
    expect(const CommitmentDraft().problems(now), {
      DraftProblem.text,
      DraftProblem.consequence,
      DraftProblem.date,
    });
    final d = CommitmentDraft(
      what: ' Do ',
      consequence: ' Meet ',
      dueOn: DateTime(2026, 12, 2),
    );
    expect(d.problems(now), isEmpty);
    expect(d.copyWith(dueOn: DateTime(2026, 12)).problems(now), {
      DraftProblem.date,
    });
    expect(d.body(), {
      'what': 'Do',
      'due_on': '2026-12-02',
      'consequence': 'Meet',
    });
  });

  test('FreezeDraft: a reason; a review day only if still to come', () {
    expect(const FreezeDraft().problems(now), {DraftProblem.text});
    const d = FreezeDraft(reason: ' Calls ignored ');
    expect(d.problems(now), isEmpty);
    expect(d.copyWith(reviewOn: DateTime(2026, 12, 2)).problems(now), {
      DraftProblem.date,
    });
    expect(d.body(1, 2266), {
      'campus': 1,
      'student': 2266,
      'reason': 'Calls ignored',
    });
    expect(
      d.copyWith(reviewOn: DateTime(2026, 12, 9)).body(1, 2)['review_on'],
      '2026-12-09',
    );
  });

  test('RecommendDraft: probation by default, a reason', () {
    expect(const RecommendDraft().problems(), {DraftProblem.text});
    const d = RecommendDraft(wants: 'suspension', reason: ' r ');
    expect(d.problems(), isEmpty);
    expect(d.body(1, 2), {
      'campus': 1,
      'student': 2,
      'wants': 'suspension',
      'reason': 'r',
    });
  });

  test('student filters and search (captured list)', () {
    final s = fixtureStudents().students;
    final counts = filterCounts(s);
    expect(counts[StudentFilter.all], 8);
    expect(counts[StudentFilter.frozen], 1);
    expect(counts[StudentFilter.flagged], 1);
    expect(counts[StudentFilter.attention], 4);
    expect(
      filterStudents(s, StudentFilter.all, ' dua ').single.name,
      'Dua Baig',
    );
    expect(
      filterStudents(s, StudentFilter.all, '2026000079').single.name,
      'Yahya Memon',
    );
    expect(filterStudents(s, StudentFilter.frozen, 'yahya'), isEmpty);
  });
}
