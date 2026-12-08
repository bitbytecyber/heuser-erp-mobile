import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';

part 'homework_detail.freezed.dart';
part 'homework_detail.g.dart';

/// One student's hand-in (`pending`, `submitted`, `late`, `graded`, …).
@freezed
abstract class Submission with _$Submission {
  /// Creates the hand-in.
  const factory Submission({
    required String id,
    required int student,
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @Default('pending') String status,
    @JsonKey(name: 'submitted_at') String? submittedAt,
    @Default('') String text,
    @Default(<TeacherFile>[]) List<TeacherFile> attachments,
    @JsonKey(name: 'marks_obtained') int? marksObtained,
    @Default('') String feedback,
    @JsonKey(name: 'graded_at') String? gradedAt,
  }) = _Submission;
  const Submission._();

  /// From JSON.
  factory Submission.fromJson(Map<String, dynamic> json) =>
      _$SubmissionFromJson(json);

  /// Something came in (on time or late, marked or not).
  bool get handedIn =>
      status == 'submitted' || status == 'late' || status == 'graded';

  /// Marked.
  bool get isGraded => status == 'graded';
}

/// `GET homework/{id}/`: the homework, whether the caller may change it, and
/// every student's hand-in.
@freezed
abstract class HomeworkDetail with _$HomeworkDetail {
  /// Creates the detail.
  const factory HomeworkDetail({
    required TeacherHomework homework,
    @JsonKey(name: 'can_set') @Default(false) bool canSet,
    @Default(<Submission>[]) List<Submission> submissions,
  }) = _HomeworkDetail;

  /// From the cached JSON.
  factory HomeworkDetail.fromJson(Map<String, dynamic> json) =>
      _$HomeworkDetailFromJson(json);

  /// From the server's flat payload (the homework's fields beside
  /// `can_set` and `submissions`).
  factory HomeworkDetail.fromServer(Map<String, dynamic> json) =>
      HomeworkDetail(
        homework: TeacherHomework.fromJson(json),
        canSet: json['can_set'] == true,
        submissions: [
          for (final s in json['submissions'] as List<dynamic>? ?? const [])
            Submission.fromJson(s as Map<String, dynamic>),
        ],
      );
}

/// `POST homework/submissions/{id}/grade/`: the hand-in after marking.
@freezed
abstract class GradeResult with _$GradeResult {
  /// Creates the result.
  const factory GradeResult({
    required String id,
    @Default('graded') String status,
    @JsonKey(name: 'marks_obtained') int? marksObtained,
    @Default('') String feedback,
  }) = _GradeResult;

  /// From JSON.
  factory GradeResult.fromJson(Map<String, dynamic> json) =>
      _$GradeResultFromJson(json);
}
