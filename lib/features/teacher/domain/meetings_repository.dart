import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';

/// Parent–teacher meeting requests addressed to the teacher, cache first,
/// inviting a student's guardians, and answering.
abstract interface class MeetingsRepository {
  /// The list as last read here.
  Future<PtmPage?> cachedRequests({required int userId});

  /// The list; cached.
  Future<Result<PtmPage>> fetchRequests({required int userId});

  /// One request as last read here.
  Future<PtmRequest?> cachedRequest(String id, {required int userId});

  /// One request; cached.
  Future<Result<PtmRequest>> fetchRequest(String id, {required int userId});

  /// The guardians of [student].
  Future<Result<List<GuardianContact>>> guardians(int student);

  /// Sends [draft] as the signed-in teacher.
  Future<Result<PtmRequest>> invite(MeetingDraft draft, {required int userId});

  /// Answers request [id].
  Future<Result<PtmRequest>> respond(String id, MeetingReply reply);

  /// The teacher's students matching [query].
  Future<Result<List<StudentPick>>> searchStudents(
    String query, {
    required int userId,
    int offset = 0,
  });
}
