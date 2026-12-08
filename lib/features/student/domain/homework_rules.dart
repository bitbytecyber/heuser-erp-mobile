import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';

/// The status tabs of the Homework page (the web's To do / Handed in /
/// Marked).
enum HomeworkFilter {
  /// Not handed in yet.
  toDo,

  /// Handed in (on time or late), not marked.
  handedIn,

  /// Marked.
  marked,
}

/// The groups the To do tab is split into, most urgent first.
enum DueGroup {
  /// The deadline has passed.
  overdue,

  /// Due within the next seven days.
  thisWeek,

  /// Due later.
  later,

  /// No deadline.
  noDeadline,
}

/// How many days count as "this week".
const dueSoonDays = 7;

/// Most files one hand-in may carry (`attachments.MAX_ATTACHMENTS_PER_RECORD`).
const handInMaxFiles = 10;

/// Largest file the server takes (`attachments.MAX_ATTACHMENT_BYTES`).
const int handInMaxBytes = 10 * 1024 * 1024;

/// Whether [i] still has to be handed in.
bool isToDo(HomeworkItem i) =>
    i.status == HomeworkStatus.pending || i.status == HomeworkStatus.unknown;

/// Whether [i] is on the tab [f].
bool onTab(HomeworkItem i, HomeworkFilter f) => switch (f) {
  HomeworkFilter.toDo => isToDo(i),
  HomeworkFilter.handedIn =>
    i.status == HomeworkStatus.submitted || i.status == HomeworkStatus.late,
  HomeworkFilter.marked => i.status == HomeworkStatus.graded,
};

/// Still to do and past its deadline at [now].
bool isOverdue(HomeworkItem i, DateTime now) {
  final due = i.due;
  return isToDo(i) && due != null && due.isBefore(now);
}

/// Where a to-do item sits at [now].
DueGroup dueGroup(HomeworkItem i, DateTime now) {
  final due = i.due;
  if (due == null) return DueGroup.noDeadline;
  if (due.isBefore(now)) return DueGroup.overdue;
  final soon = DateTime(now.year, now.month, now.day + dueSoonDays + 1);
  return due.isBefore(soon) ? DueGroup.thisWeek : DueGroup.later;
}

/// [items] on tab [tab] for subject [course] (`null`: every subject),
/// ordered for the tab: to do by deadline (none last), handed in and
/// marked newest first.
List<HomeworkItem> visibleHomework(
  List<HomeworkItem> items, {
  required HomeworkFilter tab,
  int? course,
}) {
  final out = [
    for (final i in items)
      if (onTab(i, tab) && (course == null || i.course == course)) i,
  ];
  int byDue(HomeworkItem a, HomeworkItem b) {
    final x = a.due;
    final y = b.due;
    if (x == null || y == null) {
      return (x == null ? 1 : 0) - (y == null ? 1 : 0);
    }
    return x.compareTo(y);
  }

  int newest(String? a, String? b) => (b ?? '').compareTo(a ?? '');
  out.sort(switch (tab) {
    HomeworkFilter.toDo => byDue,
    HomeworkFilter.handedIn => (a, b) => newest(a.submittedAt, b.submittedAt),
    HomeworkFilter.marked => (a, b) => newest(
      a.gradedAt ?? a.submittedAt,
      b.gradedAt ?? b.submittedAt,
    ),
  });
  return out;
}

/// To-do [items] (already ordered) split into non-empty [DueGroup]s.
List<(DueGroup, List<HomeworkItem>)> groupToDo(
  List<HomeworkItem> items,
  DateTime now,
) {
  final groups = <DueGroup, List<HomeworkItem>>{};
  for (final i in items) {
    (groups[dueGroup(i, now)] ??= []).add(i);
  }
  return [
    for (final g in DueGroup.values)
      if (groups[g] case final list?) (g, list),
  ];
}

/// The band's figures: what is left to hand in.
typedef HomeworkSummary = ({int toDo, int overdue, HomeworkItem? next});

/// [items]' to-do count, how many are overdue, and the next deadline still
/// ahead at [now].
HomeworkSummary homeworkSummary(List<HomeworkItem> items, DateTime now) {
  final todo = visibleHomework(items, tab: HomeworkFilter.toDo);
  return (
    toDo: todo.length,
    overdue: todo.where((i) => isOverdue(i, now)).length,
    next: todo.where((i) => i.due != null && !i.due!.isBefore(now)).firstOrNull,
  );
}

/// How many pieces of [course] (`null`: all) are still to do.
int toDoCount(List<HomeworkItem> items, {int? course}) => items
    .where((i) => isToDo(i) && (course == null || i.course == course))
    .length;

/// The most urgent to-do pieces for Today: overdue first, then by deadline.
List<HomeworkItem> mostUrgent(List<HomeworkItem> items, {int max = 3}) =>
    visibleHomework(items, tab: HomeworkFilter.toDo).take(max).toList();

/// Whether the student may still hand [i] in (again): until it is marked.
bool canHandIn(HomeworkItem i) => i.status != HomeworkStatus.graded;

/// Whether [i] has been handed in at least once.
bool isHandedIn(HomeworkItem i) => !isToDo(i);

/// [list] with [item]'s row replaced (detail fields dropped, as the list
/// carries them).
HomeworkList withRow(HomeworkList list, HomeworkItem item) {
  final row = item.copyWith(
    description: null,
    attachments: const [],
    submission: null,
  );
  return list.copyWith(
    items: [
      for (final i in list.items)
        if (i.id == item.id) row else i,
    ],
  );
}

/// Why a hand-in cannot be sent as it is.
enum HandInProblem {
  /// Neither text nor a file.
  empty,

  /// More than [handInMaxFiles] files.
  tooManyFiles,

  /// A file over [handInMaxBytes].
  fileTooLarge,
}

/// The form's own checks; `null` when it can be sent. [sizes] are the
/// byte sizes of the picked files.
HandInProblem? checkHandIn({required String text, required List<int> sizes}) {
  if (text.trim().isEmpty && sizes.isEmpty) return HandInProblem.empty;
  if (sizes.length > handInMaxFiles) return HandInProblem.tooManyFiles;
  if (sizes.any((s) => s > handInMaxBytes)) return HandInProblem.fileTooLarge;
  return null;
}
