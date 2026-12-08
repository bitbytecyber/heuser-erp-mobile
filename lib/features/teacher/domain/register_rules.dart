import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';

// The register's rules, line for line with the web's `register-screen.tsx`
// and the server's `academic_ops/services/register.py` (`mark_session`,
// `_gate_check`, `_check_times`). The server checks every one again.

/// Why a register opens read-only, or `null` when it can be marked.
enum ReadOnlyReason {
  /// The day is closed; only the ADM can reopen it.
  dayClosed,

  /// Not the caller's class to mark (no rota, no ADM).
  notYours,

  /// The class was cancelled.
  cancelled,

  /// The class is on a later day (`future_class`).
  future,
}

/// Where [r] cannot be marked on [today], or `null`.
ReadOnlyReason? whyReadOnly(SessionRegister r, DateTime today) {
  if (r.dayStatus == 'closed') return ReadOnlyReason.dayClosed;
  if (r.yourRole == null) return ReadOnlyReason.notYours;
  if (r.session.isCancelled) return ReadOnlyReason.cancelled;
  if (r.date.compareTo(isoDay(today)) > 0) return ReadOnlyReason.future;
  return null;
}

/// The ADM writes any state and is not held to the gate.
bool isAdm(SessionRegister r) => r.yourRole == 'adm';

/// Where an unmarked row starts: Bunk if the gate let them in, Not in
/// college if not, Excused for leave or an Exemption. A Hold is filled by
/// the server.
MarkState? startsAs(RegisterStudent s) {
  if (s.hold != null) return null;
  return switch (s.defaultState) {
    MarkState.bunk || MarkState.absent || MarkState.excused => s.defaultState,
    _ => null,
  };
}

/// Where the row stands on the server (its mark, else its starting state).
MarkState? standing(RegisterStudent s) => s.state ?? startsAs(s);

/// Not in college, on leave or suspended by the gate record: a marker
/// can't change the row.
bool isLocked(RegisterStudent s, SessionRegister r) => s.locked && !isAdm(r);

/// A row the caller may mark (no Hold, not locked).
bool isOpen(RegisterStudent s, SessionRegister r) =>
    s.hold == null && !isLocked(s, r);

/// The marks the caller may enter on [s], in the order they are offered.
List<MarkState> choicesFor(RegisterStudent s, SessionRegister r) {
  if (s.exemption != null && !isAdm(r)) {
    // Excused by a department; Present when they came back.
    return const [MarkState.excused, MarkState.present];
  }
  if (isAdm(r)) {
    return const [
      MarkState.present,
      MarkState.late,
      MarkState.bunk,
      MarkState.absent,
      MarkState.excused,
      MarkState.suspended,
    ];
  }
  // Came in through the gate: on campus but not in class is a bunk, so the
  // server refuses Not in college (`in_college`).
  final inCollege = r.gateFirst && s.defaultState == MarkState.bunk;
  return [
    MarkState.present,
    MarkState.late,
    MarkState.bunk,
    if (!inCollege) MarkState.absent,
  ];
}

/// The draft a register opens with: every row where it stands.
Map<int, MarkState> initialDraft(SessionRegister r) => {
  for (final s in r.students) s.student: ?standing(s),
};

/// Open rows whose draft differs from where they stand: only these are sent
/// (untouched rows keep their gate state, which the server writes once the
/// class has ended).
List<PendingMark> changedMarks(SessionRegister r, Map<int, MarkState> draft) =>
    [
      for (final s in r.students)
        if (isOpen(s, r) &&
            draft[s.student] != null &&
            draft[s.student] != standing(s))
          PendingMark(student: s.student, state: draft[s.student]!),
    ];

bool _waitingIn(RegisterStudent s, Map<int, MarkState> draft) =>
    s.state == null &&
    s.defaultState == MarkState.bunk &&
    draft[s.student] == MarkState.bunk;

/// "Everyone else present": open rows not yet marked, or still waiting on
/// their gate Bunk, become Present; only students the gate let in (or every
/// open row while the gate rule is off). Exempted rows stay Excused.
Map<int, MarkState> restPresent(SessionRegister r, Map<int, MarkState> draft) =>
    {
      ...draft,
      for (final s in r.students)
        if (isOpen(s, r) &&
            s.exemption == null &&
            (draft[s.student] == null || _waitingIn(s, draft)) &&
            (s.defaultState == null || s.defaultState == MarkState.bunk))
          s.student: MarkState.present,
    };

/// The register's counts for the band.
typedef RegisterTally = ({
  int present,
  int late,
  int bunk,
  int absent,
  int excused,
  int other,
  int toMark,
  int waiting,
});

/// Counts [draft] over [r]: each state, the open rows still unmarked and
/// those in college not yet marked into the class.
RegisterTally tallyOf(SessionRegister r, Map<int, MarkState> draft) {
  int n(MarkState m) => r.students.where((s) => draft[s.student] == m).length;
  final open = r.students.where((s) => isOpen(s, r));
  return (
    present: n(MarkState.present),
    late: n(MarkState.late),
    bunk: n(MarkState.bunk),
    absent: n(MarkState.absent),
    excused: n(MarkState.excused),
    other: n(MarkState.held) + n(MarkState.suspended),
    toMark: open.where((s) => draft[s.student] == null).length,
    waiting: open.where((s) => _waitingIn(s, draft)).length,
  );
}

/// [r] with [sent]'s marks recorded (after the server took them), so the
/// next submission is worked out from where the rows now stand.
SessionRegister withSent(SessionRegister r, PendingMarks sent) {
  final by = {for (final m in sent.marks) m.student: m.state};
  return r.copyWith(
    students: [
      for (final s in r.students)
        if (by.containsKey(s.student)) s.copyWith(state: by[s.student]) else s,
    ],
    session: r.session.copyWith(
      actualStart: sent.actualStart ?? r.session.actualStart,
      actualEnd: sent.actualEnd ?? r.session.actualEnd,
    ),
  );
}
