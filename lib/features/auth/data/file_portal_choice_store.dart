import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/auth/domain/portal_choice_store.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';

/// [PortalChoiceStore] in the per-user cache (wiped on sign-out, like every
/// other per-account file).
class FilePortalChoiceStore implements PortalChoiceStore {
  /// Creates the store over [_cache].
  FilePortalChoiceStore(this._cache);

  final JsonFileCache _cache;

  static String _key(int userId) => 'portal_choice_$userId';

  @override
  Future<Portal?> read(int userId) async {
    final json = await _cache.read(_key(userId));
    final name = json?['portal'];
    return Portal.values.where((p) => p.name == name).firstOrNull;
  }

  @override
  Future<void> write(int userId, Portal portal) =>
      _cache.write(_key(userId), {'portal': portal.name});
}
