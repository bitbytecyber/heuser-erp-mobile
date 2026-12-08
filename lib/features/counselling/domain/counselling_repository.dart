import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/session_check.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';

/// A counsellor's work (`/api/v1/subject-change/counselling/…`): reads are
/// cache first per user; every write goes once (never retried) and returns
/// what the server made.
abstract interface class CounsellingRepository {
  /// My students as last read here.
  Future<MyStudents?> cachedStudents({required int userId});

  /// My students this year; cached.
  Future<Result<MyStudents>> fetchStudents({required int userId});

  /// A student's counselling history as last read here.
  Future<SessionList?> cachedHistory(int student, {required int userId});

  /// A student's counselling history; cached.
  Future<Result<SessionList>> fetchHistory(int student, {required int userId});

  /// My sessions as last read here.
  Future<SessionList?> cachedMine({required int userId});

  /// The sessions I hold or proposed; cached.
  Future<Result<SessionList>> fetchMine({required int userId});

  /// One session as last read here.
  Future<CounsellingSession?> cachedSession(int id, {required int userId});

  /// One session with its log, commitments and shares; cached.
  Future<Result<CounsellingSession>> fetchSession(
    int id, {
    required int userId,
  });

  /// Before proposing [at] for [minutes]: the classes it falls in and the
  /// student's open flags. Writes nothing.
  Future<Result<SessionCheck>> check(
    int student,
    DateTime at,
    int minutes, {
    required int userId,
  });

  /// Records a held session or proposes one ([SessionDraft.mode]).
  Future<Result<CounsellingSession>> create(
    SessionDraft draft, {
    required int userId,
  });

  /// Marks proposed session [id] held with its notes.
  Future<Result<CounsellingSession>> hold(int id, SessionDraft draft);

  /// Marks proposed session [id] missed.
  Future<Result<CounsellingSession>> miss(int id);

  /// Cancels proposed session [id].
  Future<Result<CounsellingSession>> cancel(int id, String reason);

  /// Adds a commitment to held session [id].
  Future<Result<CounsellingSession>> commit(int id, CommitmentDraft draft);

  /// Closes commitment [id] as `kept`, `broken` or `dropped`.
  Future<Result<CounsellingSession>> closeCommitment(
    int id,
    String outcome,
    String note,
  );

  /// Shares session [id]'s private note with departments and people.
  Future<Result<CounsellingSession>> share(
    int id, {
    List<int> departments,
    List<int> users,
  });

  /// Stops share [share] of session [id].
  Future<Result<CounsellingSession>> unshare(int id, int share);

  /// Who a private note can be shared with.
  Future<Result<ShareOptions>> shareOptions({required int userId});

  /// Raises a Counselling flag on [student].
  Future<Result<CounsellingFlag>> raiseFlag(
    int student,
    String note, {
    required int userId,
  });

  /// Clears flag [id] with a note.
  Future<Result<void>> clearFlag(int id, String note);

  /// Freezes [student]'s portal; the new freeze's id.
  Future<Result<int>> freeze(
    int student,
    FreezeDraft draft, {
    required int userId,
  });

  /// Lifts freeze [id].
  Future<Result<void>> lift(int id, String note);

  /// Freezes in force (or lifted) as last read here.
  Future<FreezeList?> cachedFreezes({required int userId, bool lifted});

  /// Freezes in force (or lifted); cached.
  Future<Result<FreezeList>> fetchFreezes({required int userId, bool lifted});

  /// Recommendations open (or decided) as last read here.
  Future<RecommendationList?> cachedRecommendations({
    required int userId,
    bool decided,
  });

  /// Recommendations open (or decided); cached.
  Future<Result<RecommendationList>> fetchRecommendations({
    required int userId,
    bool decided,
  });

  /// Recommends probation or suspension for [student].
  Future<Result<Recommendation>> recommend(
    int student,
    RecommendDraft draft, {
    required int userId,
  });

  /// Declines recommendation [id] (the Head of Academics) with a reason.
  Future<Result<Recommendation>> decline(int id, String note);

  /// Notes shared with me as last read here.
  Future<SharedNotes?> cachedShared({required int userId});

  /// Notes shared with me; cached.
  Future<Result<SharedNotes>> fetchShared({required int userId});
}
