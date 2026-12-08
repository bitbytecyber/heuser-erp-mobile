import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meetings_repository.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';

/// "Invite parents to a meeting": the draft, the student search, one send.
class MeetingFormCubit extends DraftFormCubit<MeetingDraft, PtmRequest> {
  /// Creates the cubit.
  MeetingFormCubit(this._repo, {required this.userId})
    : super(
        initial: const MeetingDraft(),
        isValid: (d) => d.problems.isEmpty,
        send: (d) => _repo.invite(d, userId: userId),
      );

  final MeetingsRepository _repo;

  /// The signed-in user.
  final int userId;

  /// One page of the teacher's students matching [query].
  Future<List<StudentPick>> students(String query, int offset) async =>
      (await _repo.searchStudents(
        query,
        userId: userId,
        offset: offset,
      )).getOrElse((f) => throw Exception(f));
}

/// A request's one action: answer it (keeping it open or closing it).
class MeetingActions extends ActionCubit<PtmRequest> {
  /// Creates the cubit.
  MeetingActions(this._repo);

  final MeetingsRepository _repo;

  /// Answers request [id].
  Future<bool> respond(String id, MeetingReply reply) =>
      run(() => _repo.respond(id, reply));
}
