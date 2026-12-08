import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/quiz_options.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/outbox_flush.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';

/// Assessments and quizzes of the teacher's sections, their marks sheets,
/// and marks: sent at once and kept on the phone (an outbox, as the
/// register's) until the server has taken them.
abstract interface class MarksRepository {
  /// The sittings as last read here, or `null`.
  Future<MySittings?> cachedSittings({required int userId});

  /// `my-teaching/assessments/` for the teacher's campus; cached.
  Future<Result<MySittings>> fetchSittings({required int userId});

  /// One sitting as last read here, or `null`.
  Future<SittingDetail?> cachedSitting(int id, {required int userId});

  /// One sitting with its candidates; cached.
  Future<Result<SittingDetail>> fetchSitting(int id, {required int userId});

  /// Sends [scores] (`POST …/marks/`). Not retried: the caller decides.
  Future<Result<ScoresSaved>> send(PendingScores scores);

  /// Sends a section's marks to the Head of Academics.
  Future<Result<void>> submitSection(int sitting, int group);

  /// The submission waiting for [sitting], or `null`.
  Future<PendingScores?> pending(int sitting, {required int userId});

  /// Every submission waiting on this phone.
  Future<List<PendingScores>> allPending({required int userId});

  /// Keeps [scores] until [clearPending], replacing an older one.
  Future<void> keepPending(PendingScores scores, {required int userId});

  /// Drops the submission for [sitting].
  Future<void> clearPending(int sitting, {required int userId});

  /// Sends every waiting submission (the shell's sync).
  Future<FlushResult> flushPending({required int userId});

  /// What "Declare a quiz" offers, as last read here.
  Future<QuizOptions?> cachedQuizOptions({required int userId});

  /// `assessment-ops/options/`; cached.
  Future<Result<QuizOptions>> fetchQuizOptions({required int userId});

  /// Declares [quiz]; the new sitting's id.
  Future<Result<int>> declareQuiz(QuizDraft quiz);
}
