import 'dart:async';
import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/multipart.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/homework_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart';

/// [HomeworkRepository] over [HomeworkApi] and [HomeworkQuestionApi]: the
/// list, each opened piece and Guided Study are cached per user in the
/// student cache (wiped on sign-out); questions are always live.
class HomeworkRepositoryImpl implements HomeworkRepository {
  /// Creates the repository.
  HomeworkRepositoryImpl(this._api, this._questions, this._cache)
    : _cached = CachedReads(_cache);

  final HomeworkApi _api;
  final HomeworkQuestionApi _questions;
  final JsonFileCache _cache;
  final CachedReads _cached;
  final _handedIn = StreamController<HomeworkItem>.broadcast();

  @override
  Stream<HomeworkItem> get handedIn => _handedIn.stream;

  static String _list(int userId) => 'hw_list_$userId';
  static String _detail(int userId, String id) => 'hw_${userId}_$id';

  @override
  Future<HomeworkList?> cachedList({required int userId}) =>
      _cached.read(_list(userId), HomeworkList.fromJson);

  @override
  Future<Result<HomeworkList>> fetchList({required int userId}) =>
      _cached.fetch(_list(userId), _api.fetchList, (l) => l.toJson());

  @override
  Future<HomeworkItem?> cachedDetail(String id, {required int userId}) =>
      _cached.read(_detail(userId, id), HomeworkItem.fromJson);

  @override
  Future<Result<HomeworkItem>> fetchDetail(
    String id, {
    required int userId,
  }) async {
    final r = await _cached.fetch(
      _detail(userId, id),
      () => _api.fetchDetail(id),
      (i) => i.toJson(),
    );
    if (r.valueOrNull case final item?) await _patchList(userId, item);
    return r;
  }

  @override
  Future<Result<HomeworkItem>> handIn(
    String id, {
    required int userId,
    required String text,
    List<UploadFile> files = const [],
  }) async {
    final r = await _api.handIn(id, text: text, files: files);
    if (r.valueOrNull case final item?) {
      await _cache.write(_detail(userId, id), item.toJson());
      await _patchList(userId, item);
      _handedIn.add(item);
    }
    return r;
  }

  /// The cached list with [item]'s row brought up to date, so going back
  /// shows the new status without waiting for the network.
  Future<void> _patchList(int userId, HomeworkItem item) async {
    final list = await cachedList(userId: userId);
    if (list == null || !list.items.any((i) => i.id == item.id)) return;
    await _cache.write(_list(userId), withRow(list, item).toJson());
  }

  @override
  Future<Result<Uint8List>> download(String url) => _api.download(url);

  @override
  Future<GuidedStudy?> cachedGuidedStudy({required int userId}) =>
      _cached.read('hw_guided_$userId', GuidedStudy.fromJson);

  @override
  Future<Result<GuidedStudy>> fetchGuidedStudy({required int userId}) => _cached
      .fetch('hw_guided_$userId', _api.fetchGuidedStudy, (g) => g.toJson());

  @override
  Future<Result<QuestionPage>> questions(String homework) =>
      _questions.fetchFor(homework);

  @override
  Future<Result<HomeworkQuestion>> question(String id) => _questions.fetch(id);

  @override
  Future<Result<HomeworkQuestion>> ask({
    required String homework,
    required QuestionCategory category,
    required String subject,
    required String message,
    required bool private,
  }) => _questions.ask(
    homework: homework,
    category: _categoryKey(category),
    subject: subject,
    message: message,
    private: private,
  );

  @override
  Future<Result<HomeworkQuestion>> reply(String id, String body) =>
      _questions.reply(id, body);

  @override
  Future<Result<HomeworkQuestion>> follow(String id, {required bool on}) =>
      _questions.follow(id, on: on);

  @override
  Future<Result<HomeworkQuestion>> resolve(String id, {required bool on}) =>
      _questions.resolve(id, on: on);

  @override
  Future<Result<HomeworkQuestion>> markRead(String id) =>
      _questions.markRead(id);

  static String _categoryKey(QuestionCategory c) => switch (c) {
    QuestionCategory.unclearInstructions => 'unclear_instructions',
    QuestionCategory.tooDifficult => 'too_difficult',
    QuestionCategory.needsMoreTime => 'needs_more_time',
    QuestionCategory.resourceUnavailable => 'resource_unavailable',
    QuestionCategory.technicalIssue => 'technical_issue',
    QuestionCategory.absent => 'child_absent',
    QuestionCategory.other => 'other',
  };
}
