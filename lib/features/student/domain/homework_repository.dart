import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/multipart.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

/// The student's homework, its questions and Guided Study. Reads are cache
/// first: `cached*` returns the copy saved on this device for the user (or
/// `null`), `fetch*` goes to the server and replaces it on success.
abstract class HomeworkRepository {
  /// The cached list, or `null`.
  Future<HomeworkList?> cachedList({required int userId});

  /// Fetches the list; a success is cached.
  Future<Result<HomeworkList>> fetchList({required int userId});

  /// The cached detail of homework [id], or `null`.
  Future<HomeworkItem?> cachedDetail(String id, {required int userId});

  /// Fetches homework [id] with its files and the student's submission; a
  /// success is cached and its list row refreshed.
  Future<Result<HomeworkItem>> fetchDetail(String id, {required int userId});

  /// Hands homework [id] in (again): [text] and/or [files]. A success
  /// replaces the cached detail and its list row.
  Future<Result<HomeworkItem>> handIn(
    String id, {
    required int userId,
    required String text,
    List<UploadFile> files = const [],
  });

  /// Every piece handed in from now on, as the server answered it, so the
  /// list (and Today's card) catch up wherever the student is.
  Stream<HomeworkItem> get handedIn;

  /// Downloads a homework or submission file.
  Future<Result<Uint8List>> download(String url);

  /// The cached Guided Study page, or `null`.
  Future<GuidedStudy?> cachedGuidedStudy({required int userId});

  /// Fetches Guided Study; a success is cached.
  Future<Result<GuidedStudy>> fetchGuidedStudy({required int userId});

  /// Questions about homework [homework] the student may see.
  Future<Result<QuestionPage>> questions(String homework);

  /// One question with its thread.
  Future<Result<HomeworkQuestion>> question(String id);

  /// Asks the teacher about homework [homework].
  Future<Result<HomeworkQuestion>> ask({
    required String homework,
    required QuestionCategory category,
    required String subject,
    required String message,
    required bool private,
  });

  /// Replies in the student's own question [id].
  Future<Result<HomeworkQuestion>> reply(String id, String body);

  /// Follows ("I have the same question") or unfollows a classmate's.
  Future<Result<HomeworkQuestion>> follow(String id, {required bool on});

  /// Marks the student's own question resolved, or reopens it.
  Future<Result<HomeworkQuestion>> resolve(String id, {required bool on});

  /// Marks question [id] read.
  Future<Result<HomeworkQuestion>> markRead(String id);
}
