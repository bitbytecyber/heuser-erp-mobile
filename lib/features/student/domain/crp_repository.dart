import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';

/// The student's Career Readiness Program data, cache first.
abstract class CrpRepository {
  /// The cached page, or `null`.
  Future<StudentCrp?> cached({required int userId});

  /// Fetches the page; a success is cached.
  Future<Result<StudentCrp>> fetch({required int userId});

  /// What stops the student joining [group] (a refusal is data).
  Future<Result<CrpCheck>> check(int group);

  /// Joins [group]: a seat held until the fee is paid.
  Future<Result<CrpPlace>> join(int group);

  /// Leaves a place (before the group's second class only).
  Future<Result<CrpPlace>> leave(int membership);

  /// Appeals a withdrawal to the Head of Academics.
  Future<Result<int>> appeal(int withdrawal, String grounds);
}
