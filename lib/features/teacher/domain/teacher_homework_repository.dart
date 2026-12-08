import 'package:heuser_erp_mobile/core/network/multipart.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

/// New homework as the form collects it.
typedef NewHomework = ({
  int group,
  String title,
  String description,
  String type,
  DateTime? due,
  int? maxMarks,
  List<UploadFile> files,
});

/// A teacher's homework (`homework/`) and the questions about it
/// (`homework-help/assignment-queries/`), cache first.
abstract interface class TeacherHomeworkRepository {
  /// The board as last read, or `null`.
  Future<HomeworkBoard?> cachedBoard({required int userId});

  /// Reads the board for the teacher's academic year; cached.
  Future<Result<HomeworkBoard>> fetchBoard({required int userId});

  /// One piece of homework as last read, or `null`.
  Future<HomeworkDetail?> cachedDetail(String id, {required int userId});

  /// Reads one piece with every hand-in; cached.
  Future<Result<HomeworkDetail>> fetchDetail(String id, {required int userId});

  /// Sets homework (multipart, with files).
  Future<Result<TeacherHomework>> create(NewHomework homework);

  /// Marks a hand-in ([marks] `null` for feedback only).
  Future<Result<GradeResult>> grade(
    String submission, {
    required int? marks,
    required String feedback,
  });

  /// The questions as last read, or `null`.
  Future<QuestionPage?> cachedQuestions({required int userId});

  /// Reads every question about the teacher's homework; cached.
  Future<Result<QuestionPage>> fetchQuestions({required int userId});

  /// One question with its thread.
  Future<Result<HomeworkQuestion>> fetchQuestion(String id);

  /// Replies on a question's thread.
  Future<Result<HomeworkQuestion>> reply(String id, String body);

  /// Marks a question resolved, or reopens it.
  Future<Result<HomeworkQuestion>> resolve(String id, {required bool on});

  /// Marks a question read.
  Future<Result<HomeworkQuestion>> markRead(String id);
}
