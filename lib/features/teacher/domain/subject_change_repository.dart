import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';

/// Subject change requests the teacher raised, cache first, and raising one.
abstract interface class ChangeRequestsRepository {
  /// The list as last read here.
  Future<ChangeList?> cachedRequests({required int userId});

  /// The list; cached.
  Future<Result<ChangeList>> fetchRequests({required int userId});

  /// One request as last read here.
  Future<ChangeRequest?> cachedRequest(int id, {required int userId});

  /// One request; cached.
  Future<Result<ChangeRequest>> fetchRequest(int id, {required int userId});

  /// What may be asked for [student].
  Future<Result<RaiseOptions>> options(int student, {required int userId});

  /// Raises [draft].
  Future<Result<ChangeRequest>> raise(ChangeDraft draft, {required int userId});
}
