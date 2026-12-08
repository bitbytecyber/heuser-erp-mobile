import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_rules.dart';

import '../teacher_fixtures.dart';

/// An open register built from the captured closed one: the same rows, the
/// marks cleared, the day open (as on the morning of a class).
SessionRegister openRegister({String role = 'marker', bool gate = true}) {
  final r = fixtureRegister('register_closed');
  return r.copyWith(
    dayStatus: 'open',
    yourRole: role,
    gateFirst: gate,
    students: [for (final s in r.students) s.copyWith(state: null)],
  );
}

void main() {
  final today = DateTime(2026, 12, 1, 9);

  test('why a register reads only', () {
    expect(
      whyReadOnly(fixtureRegister('register_closed'), today),
      ReadOnlyReason.dayClosed,
    );
    final open = openRegister();
    expect(whyReadOnly(open, today), isNull);
    expect(
      whyReadOnly(open.copyWith(yourRole: null), today),
      ReadOnlyReason.notYours,
    );
    expect(
      whyReadOnly(
        open.copyWith(session: open.session.copyWith(state: 'cancelled')),
        today,
      ),
      ReadOnlyReason.cancelled,
    );
    expect(whyReadOnly(open, DateTime(2026, 11, 30)), ReadOnlyReason.future);
  });

  test('rows start from the gate: Bunk inside, Not in college outside', () {
    final r = openRegister();
    final inside = r.students.firstWhere(
      (s) => s.defaultState == MarkState.bunk,
    );
    final outside = r.students.firstWhere(
      (s) => s.defaultState == MarkState.absent,
    );
    expect(startsAs(inside), MarkState.bunk);
    expect(startsAs(outside), MarkState.absent);
    expect(isLocked(outside, r), isTrue);
    expect(isLocked(outside, r.copyWith(yourRole: 'adm')), isFalse);
    expect(isOpen(inside, r), isTrue);
    expect(initialDraft(r)[inside.student], MarkState.bunk);
  });

  test('in college, a marker cannot enter Not in college', () {
    final r = openRegister();
    final inside = r.students.firstWhere(
      (s) => s.defaultState == MarkState.bunk,
    );
    expect(choicesFor(inside, r), [
      MarkState.present,
      MarkState.late,
      MarkState.bunk,
    ]);
    final off = openRegister(gate: false);
    expect(choicesFor(inside, off), contains(MarkState.absent));
    expect(choicesFor(inside, r.copyWith(yourRole: 'adm')), hasLength(6));
  });

  test('an exempted row: Excused, or Present when they came back', () {
    final r = fixtureRegister('register_exemption');
    final ex = r.students.singleWhere((s) => s.exemption != null);
    expect(isOpen(ex, r), isTrue);
    expect(choicesFor(ex, r), [MarkState.excused, MarkState.present]);
    expect(initialDraft(r)[ex.student], MarkState.excused);
    expect(changedMarks(r, initialDraft(r)), isEmpty);
    final back = {...initialDraft(r), ex.student: MarkState.present};
    expect(changedMarks(r, back), [
      PendingMark(student: ex.student, state: MarkState.present),
    ]);
    // Everyone else present leaves the exemption as it is.
    expect(restPresent(r, initialDraft(r))[ex.student], MarkState.excused);
  });

  test('a hold is never open and never sent', () {
    final r = fixtureRegister('register_hold').copyWith(dayStatus: 'open');
    final held = r.students.singleWhere((s) => s.hold != null);
    expect(startsAs(held), isNull);
    expect(isOpen(held, r), isFalse);
    final draft = {...initialDraft(r), held.student: MarkState.present};
    expect(
      changedMarks(r, draft).map((m) => m.student),
      isNot(contains(held.student)),
    );
  });

  test('everyone else present: only those the gate let in', () {
    final r = openRegister();
    final draft = restPresent(r, initialDraft(r));
    for (final s in r.students) {
      expect(
        draft[s.student],
        s.defaultState == MarkState.bunk ? MarkState.present : MarkState.absent,
        reason: s.fullName,
      );
    }
    final t = tallyOf(r, draft);
    expect(t.waiting, 0);
    expect(
      t.present,
      r.students.where((s) => s.defaultState == MarkState.bunk).length,
    );
    final before = tallyOf(r, initialDraft(r));
    expect(before.waiting, t.present);
    expect(changedMarks(r, draft), hasLength(t.present));
  });

  test('a marked late stays late through everyone else present', () {
    final r = openRegister();
    final inside = r.students.firstWhere(
      (s) => s.defaultState == MarkState.bunk,
    );
    final draft = restPresent(r, {
      ...initialDraft(r),
      inside.student: MarkState.late,
    });
    expect(draft[inside.student], MarkState.late);
  });

  test('with the gate rule off, unmarked rows are still to mark', () {
    final r = openRegister(gate: false);
    final blank = r.copyWith(
      students: [
        for (final s in r.students)
          s.copyWith(defaultState: null, locked: false),
      ],
    );
    expect(tallyOf(blank, initialDraft(blank)).toMark, blank.students.length);
    final all = restPresent(blank, initialDraft(blank));
    expect(tallyOf(blank, all).toMark, 0);
  });

  test('withSent records the marks and times', () {
    final r = openRegister();
    final s = r.students.first;
    final out = withSent(
      r,
      PendingMarks(
        session: 1,
        marks: [PendingMark(student: s.student, state: MarkState.late)],
        actualStart: '08:05',
      ),
    );
    expect(out.students.first.state, MarkState.late);
    expect(out.session.actualStart, '08:05');
    expect(standing(out.students.first), MarkState.late);
  });

  test('the payload carries times only when set', () {
    expect(const PendingMarks(session: 1).body(), {'marks': <Object>[]});
    expect(
      const PendingMarks(session: 1, actualEnd: '09:00').body()['actual_end'],
      '09:00',
    );
  });
}
