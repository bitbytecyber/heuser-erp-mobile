import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';
import 'package:heuser_erp_mobile/shared/campus/campus_source.dart';

/// The campus the staff features (counselling, the staff Me area) ask for,
/// whichever portal composes them: a teacher's is their teaching year's
/// (the Teacher portal's [teaching] source, as before); anyone else's is the
/// campus of their first role that names one (office staff in the Staff
/// portal), read from the account's abilities with no network.
class PortalCampusSource implements CampusSource {
  /// Creates the source.
  PortalCampusSource(this._auth, this.teaching);

  final AuthRepository _auth;

  /// The teacher's campus.
  final CampusSource teaching;

  @override
  Future<Result<int>> campus({required int userId}) async {
    final abilities = _auth.abilities;
    if (abilities.portals.contains(Portal.teacher)) {
      return await teaching.campus(userId: userId);
    }
    final role = abilities.roles.where((r) => r.campusId != null).firstOrNull;
    if (role != null) return ok(role.campusId!);
    return await teaching.campus(userId: userId);
  }
}
