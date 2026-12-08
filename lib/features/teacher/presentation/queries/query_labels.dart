import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

/// A question's status as a pill.
(String, HTone) statusPill(Translations t, QuestionStatus s) {
  final q = t.teacher.queries;
  return switch (s) {
    QuestionStatus.open || QuestionStatus.unknown => (q.open, HTone.brand),
    QuestionStatus.answered => (q.answered, HTone.info),
    QuestionStatus.resolved => (q.resolved, HTone.success),
    QuestionStatus.closed => (q.closed, HTone.neutral),
  };
}

/// "Zainab Bukhari · Accounting: chapter review" (a guardian's marked).
String askedBy(Translations t, HomeworkQuestion q) {
  final who = q.raisedByName ?? q.studentName ?? '';
  final what = q.assignmentTitle ?? '';
  return q.raisedByRole == 'guardian'
      ? t.teacher.queries.fromGuardian(name: who, homework: what)
      : t.teacher.queries.fromStudent(name: who, homework: what);
}
