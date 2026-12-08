import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';

/// Exemptions an Issuer makes and manages.
abstract interface class ExemptionsRepository {
  /// The list ([status]: `active`, `past`, `cancelled` or `all`) as last
  /// read here.
  Future<ExemptionList?> cachedList(String status, {required int userId});

  /// The list; cached.
  Future<Result<ExemptionList>> fetchList(String status, {required int userId});

  /// One exemption.
  Future<Result<Exemption>> fetchOne(int id);

  /// What the caller may issue for.
  Future<Result<ExemptionOptions>> options({required int userId});

  /// Students on the campus matching [query].
  Future<Result<List<ExemptStudent>>> searchStudents(
    String query, {
    required int userId,
  });

  /// Class groups matching [query].
  Future<Result<List<ExemptGroup>>> searchGroups(
    String query, {
    required int userId,
  });

  /// The students of group [id] on [date].
  Future<Result<List<ExemptStudent>>> groupStudents(int id, DateTime date);

  /// What [draft] would do (writes nothing).
  Future<Result<ExemptPreview>> preview(
    ExemptionDraft draft, {
    required int userId,
  });

  /// Issues [draft].
  Future<Result<Exemption>> create(ExemptionDraft draft, {required int userId});

  /// [students] came back (every one still out, ending it early, when
  /// empty).
  Future<Result<Exemption>> release(int id, {List<int> students = const []});

  /// Cancels exemption [id].
  Future<Result<Exemption>> cancel(int id);
}
