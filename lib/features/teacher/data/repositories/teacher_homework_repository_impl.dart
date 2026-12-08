import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_homework_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart';

/// [TeacherHomeworkRepository] over [TeacherHomeworkApi] and the shared
/// [HomeworkQuestionApi]; the board, each detail and the questions cached
/// per user.
class TeacherHomeworkRepositoryImpl implements TeacherHomeworkRepository {
  /// Creates the repository.
  TeacherHomeworkRepositoryImpl(
    this._api,
    this._questions,
    this._context,
    this._cached,
  );

  final TeacherHomeworkApi _api;
  final HomeworkQuestionApi _questions;
  final TeachingContextStore _context;
  final CachedReads _cached;

  @override
  Future<HomeworkBoard?> cachedBoard({required int userId}) =>
      _cached.read('tp_${userId}_homework', HomeworkBoard.fromJson);

  @override
  Future<Result<HomeworkBoard>> fetchBoard({required int userId}) =>
      _cached.fetch('tp_${userId}_homework', () async {
        final ctx = await _context.context(userId: userId);
        final year = ctx.valueOrNull?.yearId;
        if (ctx.failureOrNull case final f?) return fail(f);
        if (year == null) return fail(const Failure.notFound());
        return await _api.fetchBoard(year);
      }, (b) => b.toJson());

  @override
  Future<HomeworkDetail?> cachedDetail(String id, {required int userId}) =>
      _cached.read('tp_${userId}_hw_$id', HomeworkDetail.fromJson);

  @override
  Future<Result<HomeworkDetail>> fetchDetail(
    String id, {
    required int userId,
  }) => _cached.fetch(
    'tp_${userId}_hw_$id',
    () => _api.fetchDetail(id),
    (d) => d.toJson(),
  );

  @override
  Future<Result<TeacherHomework>> create(NewHomework homework) =>
      _api.create(homework);

  @override
  Future<Result<GradeResult>> grade(
    String submission, {
    required int? marks,
    required String feedback,
  }) => _api.gradeSubmission(submission, marks: marks, feedback: feedback);

  @override
  Future<QuestionPage?> cachedQuestions({required int userId}) =>
      _cached.read('tp_${userId}_questions', QuestionPage.fromJson);

  @override
  Future<Result<QuestionPage>> fetchQuestions({required int userId}) => _cached
      .fetch('tp_${userId}_questions', _questions.fetchAll, (p) => p.toJson());

  @override
  Future<Result<HomeworkQuestion>> fetchQuestion(String id) =>
      _questions.fetch(id);

  @override
  Future<Result<HomeworkQuestion>> reply(String id, String body) =>
      _questions.reply(id, body);

  @override
  Future<Result<HomeworkQuestion>> resolve(String id, {required bool on}) =>
      _questions.resolve(id, on: on);

  @override
  Future<Result<HomeworkQuestion>> markRead(String id) =>
      _questions.markRead(id);
}
