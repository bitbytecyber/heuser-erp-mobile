import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

/// Questions about homework (`/api/v1/homework-help/assignment-queries/`,
/// `assessment_ops/api_homework_help.py`): the student asks the teacher
/// who set it; classmates' class-visible questions double as an answer
/// archive; the teacher answers from their queue. Every action answers the
/// whole question with its thread.
class HomeworkQuestionApi {
  /// Creates the api.
  HomeworkQuestionApi(this._dio);

  final Dio _dio;

  /// `homework-help/assignment-queries/`
  static const base = 'api/v1/homework-help/assignment-queries/';

  /// `…/{id}/`
  static String one(String id) => '$base$id/';

  /// `…/{id}/{action}/`: `messages`, `follow`, `unfollow`, `resolve`,
  /// `reopen`, `read`.
  static String action(String id, String action) => '${one(id)}$action/';

  /// `GET ?assignment=&page_size=`: questions about [homework] the student
  /// may see (theirs, and classmates' visible to the class).
  Future<Result<QuestionPage>> fetchFor(String homework, {int pageSize = 50}) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          base,
          queryParameters: {'assignment': homework, 'page_size': pageSize},
        );
        return QuestionPage.fromJson(r.data!);
      });

  /// `…/summary/`
  static const summaryPath = '${base}summary/';

  /// `GET ?status=&page_size=`: every question the signed-in person may see
  /// (a teacher: those about homework they set), newest activity first.
  Future<Result<QuestionPage>> fetchAll({String? status, int pageSize = 50}) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          base,
          queryParameters: {
            'status': ?status,
            'page_size': pageSize,
            'ordering': '-last_message_at',
          },
        );
        return QuestionPage.fromJson(r.data!);
      });

  /// `GET summary/`: open, answered, resolved, closed and unread counts.
  Future<Result<QuestionSummary>> summary() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(summaryPath);
    return QuestionSummary.fromJson(r.data!);
  });

  /// `GET {id}/` with its messages.
  Future<Result<HomeworkQuestion>> fetch(String id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(one(id));
    return HomeworkQuestion.fromJson(r.data!);
  });

  /// `POST` a new question; `400` with field errors when a field is blank.
  Future<Result<HomeworkQuestion>> ask({
    required String homework,
    required String category,
    required String subject,
    required String message,
    required bool private,
  }) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      base,
      data: {
        'assignment': homework,
        'category': category,
        'subject': subject,
        'message': message,
        'visibility': private ? 'private' : 'class',
      },
    );
    return HomeworkQuestion.fromJson(r.data!);
  });

  /// `POST {id}/messages/ {body}`; a classmate gets `403`.
  Future<Result<HomeworkQuestion>> reply(String id, String body) =>
      _post(action(id, 'messages'), {'body': body});

  /// `POST {id}/follow/` ("I have the same question") or `unfollow/`.
  Future<Result<HomeworkQuestion>> follow(String id, {required bool on}) =>
      _post(action(id, on ? 'follow' : 'unfollow'), const {});

  /// `POST {id}/resolve/` or `reopen/`.
  Future<Result<HomeworkQuestion>> resolve(String id, {required bool on}) =>
      _post(action(id, on ? 'resolve' : 'reopen'), const {});

  /// `POST {id}/read/`.
  Future<Result<HomeworkQuestion>> markRead(String id) =>
      _post(action(id, 'read'), const {});

  Future<Result<HomeworkQuestion>> _post(
    String path,
    Map<String, Object?> data,
  ) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(path, data: data);
    return HomeworkQuestion.fromJson(r.data!);
  });
}
