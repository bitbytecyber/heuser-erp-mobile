import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';

// The marks sheet's rules, line for line with the server's
// `assessment_ops/services/core.py` (`enter_marks`, `submit_sheet`) and the
// web's `sitting-screen.tsx`. The server checks every one again.

/// The result states the server knows (`MarkState`).
abstract final class Score {
  /// Sat it: the entry's text holds the marks.
  static const sat = 'sat';

  /// Missed it, not excused: counts as zero.
  static const zero = 'zero';

  /// Excused by the Head of Academics (§39); a teacher never sets it.
  static const excused = 'excused';
}

/// A row as typed on the phone: its state and, when sat, the marks text.
typedef ScoreEntry = ({String state, String text});

/// Why a typed mark cannot be sent.
enum ScoreProblem {
  /// Not a number of marks with at most two decimals.
  notANumber,

  /// Above the sitting's maximum.
  aboveMax,
}

/// A cancelled sitting takes no marks.
bool isLive(SittingDetail s) => s.status != 'cancelled';

/// The sections whose marks the caller may change: theirs, while the sheet
/// is not with the Head of Academics or approved (not sent, or returned).
Set<int> openSections(SittingDetail s) => {
  if (isLive(s))
    for (final g in s.sections)
      if (g.mine && (g.sheet == null || g.sheet!.status == 'returned')) g.id,
};

/// Whether the caller may change [c]'s mark (an excused mark is the Head
/// of Academics' alone).
bool canEnter(Candidate c, SittingDetail s) =>
    c.state != Score.excused && openSections(s).contains(c.groupId);

/// `45.0` → `45`, `12.5` → `12.5`.
String formatMarks(double v) => v == v.roundToDouble()
    ? v.toStringAsFixed(0)
    : v.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');

/// Where [c] stands on the server, as an entry; `null` when nothing is in.
ScoreEntry? entryOf(Candidate c) => switch (c.state) {
  null => null,
  Score.sat => (
    state: Score.sat,
    text: c.marks == null ? '' : formatMarks(c.marks!),
  ),
  final s => (state: s, text: ''),
};

/// [text] after a key on the pad (`0`–`9`, `.`, or `del`), or `null` when
/// the key is refused: a second point, a third decimal, or a value above
/// [max] (validation as you type, so a mark above the maximum is never on
/// screen).
String? typed(String text, String key, double max) {
  if (key == 'del') {
    return text.isEmpty ? text : text.substring(0, text.length - 1);
  }
  if (key == '.') {
    if (text.contains('.')) return null;
    return text.isEmpty ? '0.' : '$text.';
  }
  if (!RegExp(r'^\d$').hasMatch(key)) return null;
  final next = text == '0' ? key : '$text$key';
  final dot = next.indexOf('.');
  if (dot >= 0 && next.length - dot - 1 > 2) return null;
  final v = double.tryParse(next);
  if (v == null || v > max) return null;
  return next;
}

/// What is wrong with [e] against [max], or `null`.
ScoreProblem? problemOf(ScoreEntry e, double max) {
  if (e.state != Score.sat || e.text.isEmpty) return null;
  if (!RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(e.text)) {
    return ScoreProblem.notANumber;
  }
  return double.parse(e.text) > max ? ScoreProblem.aboveMax : null;
}

/// The marks a [e] stands for (`null` unless sat with a number).
double? marksOf(ScoreEntry e) =>
    e.state == Score.sat ? double.tryParse(e.text) : null;

bool _same(ScoreEntry a, ScoreEntry? b) =>
    b != null && a.state == b.state && marksOf(a) == marksOf(b);

/// The rows to send: open rows whose entry differs from the server's and
/// is complete (a sat row with no marks yet is skipped, as the server
/// would).
List<PendingScore> changedScores(SittingDetail s, Map<int, ScoreEntry> draft) =>
    [
      for (final c in s.candidates)
        if (draft[c.student] case final e?
            when canEnter(c, s) &&
                !_same(e, entryOf(c)) &&
                problemOf(e, s.maxMarks) == null &&
                !(e.state == Score.sat && marksOf(e) == null))
          PendingScore(student: c.student, state: e.state, marks: marksOf(e)),
    ];

/// [s] with [sent] recorded (after the server took them).
SittingDetail withSaved(SittingDetail s, List<PendingScore> sent) {
  final by = {for (final r in sent) r.student: r};
  return s.copyWith(
    candidates: [
      for (final c in s.candidates)
        if (by[c.student] case final r?)
          c.copyWith(state: r.state, marks: r.marks)
        else
          c,
    ],
  );
}

/// Students in section [group] with no mark on the server.
int leftIn(SittingDetail s, int group) =>
    s.candidates.where((c) => c.groupId == group && c.state == null).length;

/// Section [group] can go to the Head of Academics: open, every student
/// has a mark (`submit_sheet` refuses an incomplete sheet).
bool canSubmit(SittingDetail s, int group) =>
    openSections(s).contains(group) &&
    s.candidates.any((c) => c.groupId == group) &&
    leftIn(s, group) == 0;

/// The row after [current] in [order] the caller may enter, preferring one
/// with nothing entered yet; `null` at the end.
int? nextStudent(
  List<Candidate> order,
  int current,
  Map<int, ScoreEntry> draft,
  SittingDetail s,
) {
  final at = order.indexWhere((c) => c.student == current);
  final after = order.skip(at + 1).where((c) => canEnter(c, s)).toList();
  bool empty(Candidate c) {
    final e = draft[c.student] ?? entryOf(c);
    return e == null || (e.state == Score.sat && e.text.isEmpty);
  }

  return (after.where(empty).firstOrNull ?? after.firstOrNull)?.student;
}

/// Sittings with marks still to enter in a section that takes them (not
/// sent, or returned): Today's "Marks to enter".
List<MySitting> sittingsToEnter(MySittings all) => [
  for (final s in all.rows)
    if (s.left > 0 &&
        s.sections.any((g) => g.sheet == null || g.sheet == 'returned'))
      s,
];

/// Sections the Head of Academics sent back for correction.
int sectionsReturned(MySittings all) => [
  for (final s in all.rows) ...s.sections.where((g) => g.sheet == 'returned'),
].length;

/// [r] as an entry on screen.
ScoreEntry entryOfScore(PendingScore r) =>
    (state: r.state, text: r.marks == null ? '' : formatMarks(r.marks!));
