import 'package:heuser_erp_mobile/core/auth/auth_signals.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/account/data/datasources/account_security_api.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart';

/// [AccountSecurityRepository] over [AccountSecurityApi]. The overview is
/// cached per user; a dead session (allauth `401` unauthenticated or `410`)
/// is reported to the auth layer through [AuthSignals].
class AccountSecurityRepositoryImpl implements AccountSecurityRepository {
  /// Creates the repository.
  AccountSecurityRepositoryImpl(this._api, JsonFileCache cache, this._signals)
    : _cached = CachedReads(cache);

  final AccountSecurityApi _api;
  final CachedReads _cached;
  final AuthSignals _signals;

  static String _key(int userId) => 'security_$userId';

  Future<Result<T>> _watch<T>(Future<Result<T>> call) async {
    final r = await call;
    if (r.failureOrNull is Unauthenticated) {
      _signals.onSessionRejected?.call(
        Uri.parse(AccountSecurityApi.session),
        401,
      );
    }
    return r;
  }

  @override
  Future<SecurityOverview?> cached({required int userId}) =>
      _cached.read(_key(userId), SecurityOverview.fromJson);

  @override
  Future<Result<SecurityOverview>> fetch({required int userId}) =>
      _cached.fetch(_key(userId), () => _watch(_load()), (o) => o.toJson());

  Future<Result<SecurityOverview>> _load() async {
    final (password, authenticators, sessions) = await (
      _api.fetchHasUsablePassword(),
      _api.fetchAuthenticators(),
      _api.fetchSessions(),
    ).wait;
    for (final f in [
      password.failureOrNull,
      authenticators.failureOrNull,
      sessions.failureOrNull,
    ]) {
      if (f != null) return fail(f);
    }
    return ok(
      SecurityOverview(
        hasUsablePassword: password.valueOrNull!,
        authenticators: authenticators.valueOrNull!,
        sessions: sessions.valueOrNull!,
      ),
    );
  }

  @override
  Future<Result<TotpSetup>> totpSetup() => _watch(_api.fetchTotpSetup());

  @override
  Future<Result<void>> activateTotp(String code) =>
      _watch(_api.activateTotp(code.replaceAll(RegExp(r'\s'), '')));

  @override
  Future<Result<void>> deactivateTotp() => _watch(_api.deactivateTotp());

  @override
  Future<Result<RecoveryCodes>> recoveryCodes() =>
      _watch(_api.fetchRecoveryCodes());

  @override
  Future<Result<RecoveryCodes>> regenerateRecoveryCodes() =>
      _watch(_api.regenerateRecoveryCodes());

  @override
  Future<Result<List<SignedInSession>>> endSessions(List<int> ids) =>
      _watch(_api.endSessions(ids));

  @override
  Future<Result<void>> reauthenticate({String? password, String? code}) {
    if (code != null) {
      return _watch(
        _api.reauthenticateWithCode(code.replaceAll(RegExp(r'\s'), '')),
      );
    }
    return _watch(_api.reauthenticateWithPassword(password ?? ''));
  }
}
