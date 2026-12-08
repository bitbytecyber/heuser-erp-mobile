import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_week.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ops_session.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teaching_context.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

part 'teacher_home.freezed.dart';
part 'teacher_home.g.dart';

/// Today for a teacher (`GET my-teaching/home/`,
/// `assessment_ops/api_teaching.py`): the day's classes and the next one this
/// week, the registers of those classes the teacher may mark (`null` without
/// a marking role), the homework with hand-ins waiting and the question
/// counts. [context] is the campus the app keeps beside it.
@freezed
abstract class TeacherHome with _$TeacherHome {
  /// Creates the bundle.
  const factory TeacherHome({
    required String day,
    required TeachingContext context,
    @Default(<MyClass>[]) List<MyClass> classes,
    MyClass? nextClass,
    SessionsDay? registers,
    HomeworkBoard? homework,
    QuestionSummary? questions,
  }) = _TeacherHome;

  /// From the cached JSON.
  factory TeacherHome.fromJson(Map<String, dynamic> json) =>
      _$TeacherHomeFromJson(json);

  /// From the server's payload (unwrapped) and the campus.
  factory TeacherHome.fromServer(
    Map<String, dynamic> json,
    TeachingContext context,
  ) {
    Map<String, dynamic>? map(String key) => json[key] is Map<String, dynamic>
        ? json[key] as Map<String, dynamic>
        : null;
    final next = map('next_class');
    final registers = map('registers');
    final homework = map('homework');
    final questions = map('questions');
    return TeacherHome(
      day: json['date'] as String,
      context: context,
      classes: [
        for (final c in json['classes'] as List<dynamic>? ?? const [])
          MyClass.fromJson(c as Map<String, dynamic>),
      ],
      nextClass: next == null ? null : MyClass.fromJson(next),
      registers: registers == null ? null : SessionsDay.fromJson(registers),
      homework: homework == null ? null : HomeworkBoard.fromJson(homework),
      questions: questions == null ? null : QuestionSummary.fromJson(questions),
    );
  }
}
