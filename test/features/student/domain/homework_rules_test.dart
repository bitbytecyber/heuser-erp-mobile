import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';

import '../homework_fixtures.dart';

void main() {
  final list = homeworkListFixture();
  HomeworkItem byTitle(String t) => list.items.firstWhere((i) => i.title == t);
  final moles = byTitle('Moles and titration practice');
  // The evening before Moles is due (device-local, whatever the zone).
  final now = moles.due!.subtract(const Duration(hours: 11));

  test('tabs: to do, handed in (on time or late), marked', () {
    int count(HomeworkFilter f) => visibleHomework(list.items, tab: f).length;
    expect(count(HomeworkFilter.toDo), 8);
    expect(count(HomeworkFilter.handedIn), 3);
    expect(count(HomeworkFilter.marked), 3);
    expect(toDoCount(list.items), 8);
    expect(toDoCount(list.items, course: 13), 2);
  });

  test('to do runs by deadline with no deadline last; marked newest first', () {
    final todo = visibleHomework(list.items, tab: HomeworkFilter.toDo);
    expect(
      todo.first.due!.isBefore(todo[1].due!) || todo.first.due == todo[1].due,
      isTrue,
    );
    expect(todo.last.dueDate, isNull);
    final marked = visibleHomework(list.items, tab: HomeworkFilter.marked);
    expect(marked.map((i) => i.marksObtained), [17, 18, 14]);
    final handed = visibleHomework(list.items, tab: HomeworkFilter.handedIn);
    expect(handed.first.title, 'Binary search trace table');
    expect(
      visibleHomework(
        list.items,
        tab: HomeworkFilter.toDo,
        course: 4,
      ).every((i) => i.course == 4),
      isTrue,
    );
  });

  test('groups: overdue, this week, later, no deadline', () {
    final groups = groupToDo(
      visibleHomework(list.items, tab: HomeworkFilter.toDo),
      now,
    );
    expect(groups.map((g) => g.$1), [
      DueGroup.overdue,
      DueGroup.thisWeek,
      DueGroup.noDeadline,
    ]);
    expect(groups.first.$2.map((i) => i.title), [
      'Computer Science: worksheet 3',
      'Chemistry: worksheet 3',
    ]);
    final far = moles.copyWith(
      dueDate: now.add(const Duration(days: 20)).toIso8601String(),
    );
    expect(dueGroup(far, now), DueGroup.later);
  });

  test('summary: what is left, overdue, the next deadline', () {
    final s = homeworkSummary(list.items, now);
    expect((s.toDo, s.overdue, s.next?.title), (8, 2, moles.title));
    expect(isOverdue(byTitle('Chemistry: worksheet 3'), now), isTrue);
    expect(isOverdue(byTitle('Accounting: worksheet 3'), now), isFalse);
    expect(mostUrgent(list.items).length, 3);
    final none = homeworkSummary(const [], now);
    expect((none.toDo, none.overdue, none.next), (0, 0, null));
  });

  test('hand-in rules and checks', () {
    expect(canHandIn(byTitle('Titration practical write-up')), isFalse);
    expect(canHandIn(byTitle('Accounting: worksheet 3')), isTrue);
    expect(isHandedIn(byTitle('Accounting: worksheet 3')), isTrue);
    expect(checkHandIn(text: ' ', sizes: const []), HandInProblem.empty);
    expect(checkHandIn(text: 'a', sizes: const []), isNull);
    expect(checkHandIn(text: '', sizes: const [10]), isNull);
    expect(
      checkHandIn(text: '', sizes: List.filled(11, 1)),
      HandInProblem.tooManyFiles,
    );
    expect(
      checkHandIn(text: '', sizes: const [handInMaxBytes + 1]),
      HandInProblem.fileTooLarge,
    );
  });

  test('a row replaced in the list drops the detail fields', () {
    final sent = homeworkFixture('homework_submitted');
    final next = withRow(list, sent);
    final row = next.items.firstWhere((i) => i.id == sent.id);
    expect(
      (row.status, row.isDetail, row.attachments.length),
      (HomeworkStatus.late, false, 0),
    );
    expect(next.items.length, list.items.length);
  });
}
