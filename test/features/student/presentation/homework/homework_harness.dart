import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/multipart.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

import '../../homework_fixtures.dart';

/// Answers every read from the captured fixtures (or [failure]); records
/// writes.
class FakeHomeworkRepo extends Fake implements HomeworkRepository {
  /// Creates the fake; [failure] fails every network read.
  FakeHomeworkRepo({this.failure, this.detail, this.handInResult});

  /// Fails reads when set.
  final Failure? failure;

  /// The piece opened (default: `homework_pending_files`).
  final HomeworkItem? detail;

  /// What handing in answers (default: `homework_submitted`).
  final res.Result<HomeworkItem>? handInResult;

  /// Hand-ins sent: (text, file names).
  final handIns = <(String, List<String>)>[];

  /// Replies sent.
  final replies = <String>[];

  final _handed = StreamController<HomeworkItem>.broadcast();

  @override
  Stream<HomeworkItem> get handedIn => _handed.stream;

  res.Result<T> _read<T>(T Function() value) =>
      failure == null ? res.ok(value()) : res.fail(failure!);

  @override
  Future<HomeworkList?> cachedList({required int userId}) async => null;

  @override
  Future<res.Result<HomeworkList>> fetchList({required int userId}) async =>
      _read(homeworkListFixture);

  @override
  Future<HomeworkItem?> cachedDetail(String id, {required int userId}) async =>
      null;

  @override
  Future<res.Result<HomeworkItem>> fetchDetail(
    String id, {
    required int userId,
  }) async => _read(() => detail ?? homeworkFixture('homework_pending_files'));

  @override
  Future<res.Result<HomeworkItem>> handIn(
    String id, {
    required int userId,
    required String text,
    List<UploadFile> files = const [],
  }) async {
    handIns.add((text, [for (final f in files) f.name]));
    return (handInResult ?? res.ok(homeworkFixture('homework_submitted')))
      ..fold((_) {}, _handed.add);
  }

  @override
  Future<res.Result<Uint8List>> download(String url) async =>
      res.ok(Uint8List(0));

  @override
  Future<GuidedStudy?> cachedGuidedStudy({required int userId}) async => null;

  @override
  Future<res.Result<GuidedStudy>> fetchGuidedStudy({
    required int userId,
  }) async => _read(() => guidedFixture('guided_study'));

  @override
  Future<res.Result<QuestionPage>> questions(String homework) async =>
      _read(() => questionsFixture('questions'));

  @override
  Future<res.Result<HomeworkQuestion>> question(String id) async => _read(
    () => questionFixture(id == 'peer' ? 'question_peer' : 'question_mine'),
  );

  @override
  Future<res.Result<HomeworkQuestion>> reply(String id, String body) async {
    replies.add(body);
    return res.ok(questionFixture('question_replied'));
  }

  @override
  Future<res.Result<HomeworkQuestion>> follow(
    String id, {
    required bool on,
  }) async => res.ok(questionFixture('question_followed'));

  @override
  Future<res.Result<HomeworkQuestion>> resolve(
    String id, {
    required bool on,
  }) async => res.ok(questionFixture('question_resolved'));

  @override
  Future<res.Result<HomeworkQuestion>> markRead(String id) async =>
      res.ok(questionFixture('question_read'));

  @override
  Future<res.Result<HomeworkQuestion>> ask({
    required String homework,
    required QuestionCategory category,
    required String subject,
    required String message,
    required bool private,
  }) async => res.ok(questionFixture('question_created'));
}
