import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

/// Every student-portal endpoint but `home/` answers a Restriction with a
/// 403. After a [Forbidden] failure, ask `home/` (which answers it as data)
/// whether a Restriction is in force; `null` for any other failure or when
/// none is.
Future<Restriction?> restrictionBehind(
  Failure failure,
  StudentRepository repo, {
  required int userId,
}) {
  if (failure is! Forbidden) return Future.value();
  return repo
      .fetchHome(userId: userId)
      .then((home) => home.fold((_) => null, (h) => h.restriction));
}

/// For endpoints outside the student portal (discipline, library, gallery)
/// that never answer a Restriction themselves: the one `home/` reports, as
/// the web's portal-wide hold guard checks it. `null` when none is in
/// force or `home/` cannot be read (the page then shows what it has).
Future<Restriction?> restrictionNow(
  StudentRepository repo, {
  required int userId,
}) => repo
    .fetchHome(userId: userId)
    .then((home) => home.fold((_) => null, (h) => h.restriction));

/// The Restriction an overview carries, in the backend's order of
/// precedence (`_restriction`): a suspension, a call to an office, a
/// counsellor's freeze, a CRP Head's block. `null` when none is in force.
Restriction? restrictionOf(StudentOverview o) {
  if (o.suspension case final s?) {
    return Restriction(code: RestrictionCode.suspended, suspension: s);
  }
  if (o.hold case final h?) {
    return Restriction(code: RestrictionCode.calledToOffice, hold: h);
  }
  if (o.frozen case final f?) {
    return Restriction(code: RestrictionCode.portalFrozen, frozen: f);
  }
  if (o.crpBlock case final b?) {
    return Restriction(code: RestrictionCode.crpBlocked, crpBlock: b);
  }
  return null;
}
