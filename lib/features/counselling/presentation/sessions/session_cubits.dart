import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/session_check.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/counselling_repository.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// A session's actions; each returns the session as it now stands.
class SessionActions extends ActionCubit<CounsellingSession> {
  /// Creates the cubit.
  SessionActions(this._repo);

  final CounsellingRepository _repo;

  /// The student did not come.
  Future<bool> miss(int id) => run(() => _repo.miss(id));

  /// Cancels with [reason].
  Future<bool> cancel(int id, String reason) =>
      run(() => _repo.cancel(id, reason));

  /// Closes commitment [id] as [outcome].
  Future<bool> closeCommitment(int id, String outcome, String note) =>
      run(() => _repo.closeCommitment(id, outcome, note));

  /// Shares the private note.
  Future<bool> share(
    int id, {
    List<int> departments = const [],
    List<int> users = const [],
  }) => run(() => _repo.share(id, departments: departments, users: users));

  /// Stops one share.
  Future<bool> unshare(int id, int share) =>
      run(() => _repo.unshare(id, share));
}

/// The key of a time check: the student, the time and the length.
typedef CheckKey = ({int student, DateTime at, int minutes});

/// "Log a session", "Propose a session" and "Mark held" as one form.
/// Proposing checks the time against the student's classes first
/// ([check]); a clash must be confirmed ([SessionDraft.acknowledgeClash]).
class SessionFormCubit
    extends DraftFormCubit<SessionDraft, CounsellingSession> {
  /// Creates the cubit; [session] is the proposed one being marked held.
  SessionFormCubit(
    CounsellingRepository repo, {
    required super.initial,
    required int userId,
    int? session,
    DateTime Function()? clock,
  }) : check = LookupCubit<CheckKey, SessionCheck>(
         (k) => repo.check(k.student, k.at, k.minutes, userId: userId),
       ),
       super(
         isValid: (d) => d.problems((clock ?? DateTime.now)()).isEmpty,
         send: (d) => d.mode == SessionMode.hold
             ? repo.hold(session!, d)
             : repo.create(d, userId: userId),
       );

  /// The time check for a proposal.
  final LookupCubit<CheckKey, SessionCheck> check;

  /// A proposal over classes waits for "Go ahead" to be ticked; the card
  /// says so, rather than the server's refusal landing off screen.
  bool get unconfirmedClash {
    final d = state.draft;
    return d.mode == SessionMode.propose &&
        !d.acknowledgeClash &&
        switch (check.state) {
          ReadReady(:final value) => value.classes.isNotEmpty,
          _ => false,
        };
  }

  @override
  Future<void> submit() async {
    if (unconfirmedClash) {
      // A fresh state each press, so the card scrolls back into view.
      emit(state.copyWith(checked: false));
      emit(state.copyWith(checked: true));
      return;
    }
    await super.submit();
  }

  /// Re-checks the proposed time (after a change to the day, time or length).
  Future<void> recheck() {
    final d = state.draft;
    final at = d.scheduledAt;
    final m = d.minutes;
    if (d.mode != SessionMode.propose ||
        d.student == null ||
        at == null ||
        m == null) {
      return check.load(null);
    }
    return check.load((student: d.student!, at: at, minutes: m));
  }

  @override
  Future<void> close() async {
    await check.close();
    await super.close();
  }
}

/// "Add a commitment" to a held session.
class CommitmentFormCubit
    extends DraftFormCubit<CommitmentDraft, CounsellingSession> {
  /// Creates the cubit.
  CommitmentFormCubit(
    CounsellingRepository repo, {
    required int session,
    DateTime Function()? clock,
  }) : super(
         initial: const CommitmentDraft(),
         isValid: (d) => d.problems((clock ?? DateTime.now)()).isEmpty,
         send: (d) => repo.commit(session, d),
       );
}

/// "Freeze the portal": the reason and review date; closes with the freeze.
class FreezeFormCubit extends DraftFormCubit<FreezeDraft, FreezeMark> {
  /// Creates the cubit for [student].
  FreezeFormCubit(
    CounsellingRepository repo, {
    required int student,
    required int userId,
    DateTime Function()? clock,
  }) : super(
         initial: const FreezeDraft(),
         isValid: (d) => d.problems((clock ?? DateTime.now)()).isEmpty,
         send: (d) async => (await repo.freeze(student, d, userId: userId)).map(
           (id) => FreezeMark(
             id: id,
             reason: d.reason.trim(),
             reviewOn: d.reviewOn == null ? null : isoDay(d.reviewOn!),
             since: (clock ?? DateTime.now)().toUtc().toIso8601String(),
           ),
         ),
       );
}

/// "Recommend to the Head of Academics"; closes with the recommendation.
class RecommendFormCubit
    extends DraftFormCubit<RecommendDraft, Recommendation> {
  /// Creates the cubit for [student].
  RecommendFormCubit(
    CounsellingRepository repo, {
    required int student,
    required int userId,
  }) : super(
         initial: const RecommendDraft(),
         isValid: (d) => d.problems().isEmpty,
         send: (d) => repo.recommend(student, d, userId: userId),
       );
}
