import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/day_status.dart';
import 'package:intl/intl.dart';

/// "today, 8:00", "tomorrow, 23:59", "Fri, 23:59" (this week) or
/// "Fri 4 Dec" for [when] seen at [now].
String whenLabel(DateTime when, DateTime now, Translations t) {
  final h = t.student.homework;
  final day = DateTime(when.year, when.month, when.day);
  final today = DateTime(now.year, now.month, now.day);
  final diff = day.difference(today).inDays;
  final time = clockLabel(when);
  if (diff == 0) return h.today(time: time);
  if (diff == 1) return h.tomorrow(time: time);
  if (diff > 1 && diff < 7) {
    return h.dayTime(day: DateFormat('EEE').format(when), time: time);
  }
  return DateFormat(when.year == now.year ? 'EEE d MMM' : 'd MMM y')
      .format(when);
}

/// The row's second line: the deadline for a to-do piece, when it was
/// handed in or marked otherwise.
String itemWhen(HomeworkItem i, DateTime now, Translations t) {
  final h = t.student.homework;
  final due = i.due;
  final handed = i.handedInAt;
  return switch (i.status) {
    HomeworkStatus.pending || HomeworkStatus.unknown =>
      due == null
          ? h.noDeadline
          : due.isBefore(now)
          ? h.wasDue(when: whenLabel(due, now, t))
          : h.dueOn(when: whenLabel(due, now, t)),
    HomeworkStatus.submitted =>
      handed == null
          ? h.statusSubmitted
          : h.handedInOn(when: whenLabel(handed, now, t)),
    HomeworkStatus.late =>
      handed == null
          ? h.statusLate
          : h.handedInLateOn(when: whenLabel(handed, now, t)),
    HomeworkStatus.graded => switch (_local(i.gradedAt)) {
      final at? => h.markedOn(when: whenLabel(at, now, t)),
      null => h.marked,
    },
  };
}

/// The status pill's words and tone; an overdue to-do piece reads Overdue.
(String, HTone) statusPill(HomeworkItem i, DateTime now, Translations t) {
  final h = t.student.homework;
  if (isOverdue(i, now)) return (h.statusOverdue, HTone.danger);
  return switch (i.status) {
    HomeworkStatus.pending ||
    HomeworkStatus.unknown => (h.statusPending, HTone.neutral),
    HomeworkStatus.submitted => (h.statusSubmitted, HTone.success),
    HomeworkStatus.late => (h.statusLate, HTone.warning),
    HomeworkStatus.graded => (h.statusGraded, HTone.brand),
  };
}

/// "17/20" when [i] is marked out of a number, else `null`.
String? scoreLabel(HomeworkItem i, Translations t) {
  final got = i.marksObtained;
  final max = i.maxMarks;
  if (i.status != HomeworkStatus.graded || got == null || max == null) {
    return null;
  }
  return t.student.homework.score(got: got, max: max);
}

/// A to-do group's heading.
String groupTitle(DueGroup g, Translations t) => switch (g) {
  DueGroup.overdue => t.student.homework.groupOverdue,
  DueGroup.thisWeek => t.student.homework.groupThisWeek,
  DueGroup.later => t.student.homework.groupLater,
  DueGroup.noDeadline => t.student.homework.groupNoDeadline,
};

/// A status tab's label.
String tabLabel(HomeworkFilter f, Translations t) => switch (f) {
  HomeworkFilter.toDo => t.student.homework.tabToDo,
  HomeworkFilter.handedIn => t.student.homework.tabHandedIn,
  HomeworkFilter.marked => t.student.homework.tabMarked,
};

/// A question's status, as a student reads it, and its tone.
(String, HTone) questionPill(QuestionStatus s, Translations t) {
  final h = t.student.homework;
  return switch (s) {
    QuestionStatus.open || QuestionStatus.unknown => (h.qOpen, HTone.neutral),
    QuestionStatus.answered => (h.qAnswered, HTone.brand),
    QuestionStatus.resolved => (h.qResolved, HTone.success),
    QuestionStatus.closed => (h.qClosed, HTone.neutral),
  };
}

/// A category's words in the ask form.
String categoryLabel(QuestionCategory c, Translations t) {
  final q = t.student.question;
  return switch (c) {
    QuestionCategory.unclearInstructions => q.catUnclear,
    QuestionCategory.tooDifficult => q.catTooHard,
    QuestionCategory.needsMoreTime => q.catMoreTime,
    QuestionCategory.resourceUnavailable => q.catResource,
    QuestionCategory.technicalIssue => q.catTechnical,
    QuestionCategory.absent => q.catAbsent,
    QuestionCategory.other => q.catOther,
  };
}

/// "240 KB" / "1.2 MB"; `''` when unknown.
String fileSizeLabel(int? bytes, Translations t) {
  if (bytes == null || bytes <= 0) return '';
  final h = t.student.homework;
  if (bytes < 1024 * 1024) return h.sizeKb(n: (bytes / 1024).ceil());
  return h.sizeMb(n: (bytes / (1024 * 1024)).toStringAsFixed(1));
}

DateTime? _local(String? iso) =>
    iso == null ? null : DateTime.tryParse(iso)?.toLocal();

/// The glyph beside a row's second line.
IconData whenIcon(HomeworkItem i, DateTime now) => switch (i.status) {
  _ when isOverdue(i, now) => HIcons.warning,
  HomeworkStatus.graded => HIcons.checkCircle,
  HomeworkStatus.submitted || HomeworkStatus.late => HIcons.check,
  _ => HIcons.clock,
};
