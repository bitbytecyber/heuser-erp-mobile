import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';

/// Account security on the allauth headless **app client**
/// (`/_allauth/app/v1/*`, envelope `{status, data, meta, errors}`).
///
/// Like the auth datasource, statuses below 500 are read as data: allauth
/// answers a sensitive call on a stale login with `401` + `meta.is_authenticated`
/// and the flows that confirm the user (→ [ReauthenticationRequired]), and
/// "TOTP not set up" is a `404` carrying the new secret.
class AccountSecurityApi {
  /// Creates the api.
  AccountSecurityApi(this._dio);

  final Dio _dio;

  static const _base = '_allauth/app/v1/';

  /// `auth/session`
  static const session = '${_base}auth/session';

  /// `auth/sessions`
  static const sessions = '${_base}auth/sessions';

  /// `auth/reauthenticate` (password)
  static const reauthenticate = '${_base}auth/reauthenticate';

  /// `auth/2fa/reauthenticate` (authenticator or recovery code)
  static const mfaReauthenticate = '${_base}auth/2fa/reauthenticate';

  /// `account/authenticators`
  static const authenticators = '${_base}account/authenticators';

  /// `account/authenticators/totp`
  static const totp = '${_base}account/authenticators/totp';

  /// `account/authenticators/recovery-codes`
  static const recoveryCodes = '${_base}account/authenticators/recovery-codes';

  static final Options _lenient = Options(
    validateStatus: (s) => s != null && s < 500,
  );

  Future<Result<T>> _call<T>(
    String method,
    String path,
    T Function(int status, Map<String, dynamic> body) onOk, {
    Object? data,
    bool notFoundIsData = false,
  }) async {
    final r = await safeCall(
      () => _dio.request<Map<String, dynamic>>(
        path,
        data: data,
        options: _lenient.copyWith(method: method),
      ),
    );
    return r.flatMap((res) {
      final status = res.statusCode ?? 0;
      final body = res.data ?? const <String, dynamic>{};
      if (status >= 200 && status < 300 || (notFoundIsData && status == 404)) {
        return safeParse(() => onOk(status, body));
      }
      return fail(failureFrom(status, body));
    });
  }

  /// Parses without letting a shape surprise escape.
  static Result<T> safeParse<T>(T Function() parse) {
    try {
      return ok(parse());
    } on Object catch (e) {
      return fail(Failure.unknown(cause: e));
    }
  }

  /// The [Failure] for an allauth answer that is not a success.
  static Failure failureFrom(int status, Map<String, dynamic> body) {
    final meta = body['meta'];
    final data = body['data'];
    final errors = body['errors'];
    final first = errors is List && errors.isNotEmpty && errors.first is Map
        ? errors.first as Map
        : null;
    final message = first?['message']?.toString();
    if (status == 401 && meta is Map && meta['is_authenticated'] == true) {
      final flows = data is Map ? data['flows'] : null;
      return Failure.reauthenticationRequired(
        flows: [
          if (flows is List)
            for (final f in flows)
              if (f is Map && f['id'] != null) f['id'].toString(),
        ],
      );
    }
    return switch (status) {
      401 || 410 => Failure.unauthenticated(message: message),
      403 => Failure.forbidden(message: message),
      404 => Failure.notFound(message: message),
      409 => Failure.conflict(message: message),
      429 => const Failure.rateLimited(),
      _ => Failure.validation(
        code: first?['code']?.toString() ?? 'invalid',
        message: message,
        fieldErrors: {
          if (errors is List)
            for (final e in errors)
              if (e is Map && e['param'] != null && e['message'] != null)
                e['param'].toString(): e['message'].toString(),
        },
      ),
    };
  }

  static Map<String, dynamic> _map(Object? v) =>
      v is Map ? Map<String, dynamic>.from(v) : const {};

  static List<Map<String, dynamic>> _list(Object? v) => [
    if (v is List)
      for (final e in v)
        if (e is Map) Map<String, dynamic>.from(e),
  ];

  /// `GET auth/session`: whether the account has a usable password.
  Future<Result<bool>> fetchHasUsablePassword() => _call(
    'GET',
    session,
    (_, b) => _map(_map(b['data'])['user'])['has_usable_password'] != false,
  );

  /// `GET account/authenticators`
  Future<Result<List<Authenticator>>> fetchAuthenticators() => _call(
    'GET',
    authenticators,
    (_, b) => [for (final a in _list(b['data'])) Authenticator.fromJson(a)],
  );

  /// `GET account/authenticators/totp`: the `404` (not set up) is the
  /// success path and carries the secret; a `200` means TOTP is already on
  /// ([Conflict]).
  Future<Result<TotpSetup>> fetchTotpSetup() async {
    final r = await _call<TotpSetup?>(
      'GET',
      totp,
      (s, b) => s == 404 ? TotpSetup.fromJson(_map(b['meta'])) : null,
      notFoundIsData: true,
    );
    return r.flatMap((v) => v == null ? fail(const Failure.conflict()) : ok(v));
  }

  /// `POST account/authenticators/totp {code}`: switches TOTP on.
  Future<Result<void>> activateTotp(String code) =>
      _call('POST', totp, (_, _) {}, data: {'code': code});

  /// `DELETE account/authenticators/totp`
  Future<Result<void>> deactivateTotp() => _call('DELETE', totp, (_, _) {});

  /// `GET account/authenticators/recovery-codes` (`404` when there are none).
  Future<Result<RecoveryCodes>> fetchRecoveryCodes() => _call(
    'GET',
    recoveryCodes,
    (_, b) => RecoveryCodes.fromJson(_map(b['data'])),
  );

  /// `POST account/authenticators/recovery-codes`: a new set.
  Future<Result<RecoveryCodes>> regenerateRecoveryCodes() => _call(
    'POST',
    recoveryCodes,
    (_, b) => RecoveryCodes.fromJson(_map(b['data'])),
    data: const <String, dynamic>{},
  );

  /// `GET auth/sessions`
  Future<Result<List<SignedInSession>>> fetchSessions() => _call(
    'GET',
    sessions,
    (_, b) => [for (final s in _list(b['data'])) SignedInSession.fromJson(s)],
  );

  /// `DELETE auth/sessions {sessions: [ids]}`: the sessions left.
  Future<Result<List<SignedInSession>>> endSessions(List<int> ids) => _call(
    'DELETE',
    sessions,
    (_, b) => [for (final s in _list(b['data'])) SignedInSession.fromJson(s)],
    data: {'sessions': ids},
  );

  /// `POST auth/reauthenticate {password}`
  Future<Result<void>> reauthenticateWithPassword(String password) =>
      _call('POST', reauthenticate, (_, _) {}, data: {'password': password});

  /// `POST auth/2fa/reauthenticate {code}`
  Future<Result<void>> reauthenticateWithCode(String code) =>
      _call('POST', mfaReauthenticate, (_, _) {}, data: {'code': code});
}
