import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/core/storage/json_outbox.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/marks_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/quiz_options.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/outbox_flush.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';

/// [MarksRepository]: sittings cached per user (read-only offline), and the
/// marks outbox beside the register's in the drafts folder (wiped on
/// sign-out). Sends run one at a time, whoever asks.
class MarksRepositoryImpl implements MarksRepository {
  /// Creates the repository.
  MarksRepositoryImpl(
    this._api,
    this._context,
    this._cached,
    JsonFileCache outbox,
  ) : _outbox = JsonOutbox<PendingScores>(
        outbox,
        name: 'marks_outbox',
        fromJson: PendingScores.fromJson,
        toJson: (p) => p.toJson(),
        keyOf: (p) => p.assessment,
      );

  final MarksApi _api;
  final TeachingContextStore _context;
  final CachedReads _cached;
  final JsonOutbox<PendingScores> _outbox;
  final _sends = SerialRunner();

  String _key(int userId, String what) => 'tp_${userId}_marks_$what';

  @override
  Future<MySittings?> cachedSittings({required int userId}) =>
      _cached.read(_key(userId, 'list'), MySittings.fromJson);

  @override
  Future<Result<MySittings>> fetchSittings({required int userId}) =>
      _cached.fetch(
        _key(userId, 'list'),
        () => _context.onCampus(userId, _api.fetchMine),
        (r) => r.toJson(),
      );

  @override
  Future<SittingDetail?> cachedSitting(int id, {required int userId}) =>
      _cached.read(_key(userId, '$id'), SittingDetail.fromJson);

  @override
  Future<Result<SittingDetail>> fetchSitting(int id, {required int userId}) =>
      _cached.fetch(
        _key(userId, '$id'),
        () => _api.fetchSitting(id),
        (r) => r.toJson(),
      );

  @override
  Future<Result<ScoresSaved>> send(PendingScores scores) =>
      _sends.run(() => _api.sendMarks(scores));

  @override
  Future<Result<void>> submitSection(int sitting, int group) =>
      _api.submitSection(sitting, group);

  @override
  Future<PendingScores?> pending(int sitting, {required int userId}) =>
      _outbox.find(sitting, userId: userId);

  @override
  Future<List<PendingScores>> allPending({required int userId}) =>
      _outbox.all(userId: userId);

  @override
  Future<void> keepPending(PendingScores scores, {required int userId}) =>
      _outbox.keep(scores, userId: userId);

  @override
  Future<void> clearPending(int sitting, {required int userId}) =>
      _outbox.drop(sitting, userId: userId);

  @override
  Future<FlushResult> flushPending({required int userId}) => _outbox.flush(
    userId: userId,
    runner: _sends,
    send: _api.sendMarks,
    isRefused: (p) => p.refused != null,
    markRefused: (p, f) => p.copyWith(refused: refusalText(f)),
  );

  @override
  Future<QuizOptions?> cachedQuizOptions({required int userId}) =>
      _cached.read(_key(userId, 'options'), QuizOptions.fromJson);

  @override
  Future<Result<QuizOptions>> fetchQuizOptions({required int userId}) =>
      _cached.fetch(
        _key(userId, 'options'),
        () => _context.onCampus(userId, _api.fetchOptions),
        (r) => r.toJson(),
      );

  @override
  Future<Result<int>> declareQuiz(QuizDraft quiz) => _api.declare(quiz);
}
