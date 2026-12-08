import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_security.freezed.dart';
part 'account_security.g.dart';

/// One of `GET account/authenticators` (allauth): `totp` or
/// `recovery_codes` (`webauthn` too, which the app only lists). Times are
/// epoch seconds.
@freezed
abstract class Authenticator with _$Authenticator {
  /// Creates an authenticator.
  const factory Authenticator({
    required String type,
    @JsonKey(name: 'created_at') double? createdAt,
    @JsonKey(name: 'last_used_at') double? lastUsedAt,
    @JsonKey(name: 'total_code_count') int? totalCodeCount,
    @JsonKey(name: 'unused_code_count') int? unusedCodeCount,
  }) = _Authenticator;

  /// From JSON.
  factory Authenticator.fromJson(Map<String, dynamic> json) =>
      _$AuthenticatorFromJson(json);
}

/// What `GET account/authenticators/totp` returns while TOTP is **not** set
/// up: a `404` whose `meta` carries a fresh secret and its `otpauth://` URL.
@freezed
abstract class TotpSetup with _$TotpSetup {
  /// Creates the setup.
  const factory TotpSetup({
    required String secret,
    @JsonKey(name: 'totp_url') required String totpUrl,
  }) = _TotpSetup;

  /// From the `meta` object.
  factory TotpSetup.fromJson(Map<String, dynamic> json) =>
      _$TotpSetupFromJson(json);
}

/// `GET/POST account/authenticators/recovery-codes`.
@freezed
abstract class RecoveryCodes with _$RecoveryCodes {
  /// Creates the codes.
  const factory RecoveryCodes({
    @JsonKey(name: 'unused_codes')
    @Default(<String>[])
    List<String> unusedCodes,
    @JsonKey(name: 'total_code_count') @Default(0) int totalCodeCount,
    @JsonKey(name: 'unused_code_count') @Default(0) int unusedCodeCount,
  }) = _RecoveryCodes;

  /// From the `data` object.
  factory RecoveryCodes.fromJson(Map<String, dynamic> json) =>
      _$RecoveryCodesFromJson(json);
}

/// One of `GET auth/sessions`: a device signed in to the account.
@freezed
abstract class SignedInSession with _$SignedInSession {
  /// Creates a session.
  const factory SignedInSession({
    required int id,
    @JsonKey(name: 'is_current') @Default(false) bool isCurrent,
    @Default('') String ip,
    @JsonKey(name: 'user_agent') @Default('') String userAgent,
    @JsonKey(name: 'created_at') double? createdAt,
    @JsonKey(name: 'last_seen_at') double? lastSeenAt,
  }) = _SignedInSession;

  /// From JSON.
  factory SignedInSession.fromJson(Map<String, dynamic> json) =>
      _$SignedInSessionFromJson(json);
}

/// The Security page in one read: whether the account has a password, its
/// authenticators and the signed-in devices.
@freezed
abstract class SecurityOverview with _$SecurityOverview {
  /// Creates the overview.
  const factory SecurityOverview({
    @Default(true) bool hasUsablePassword,
    @Default(<Authenticator>[]) List<Authenticator> authenticators,
    @Default(<SignedInSession>[]) List<SignedInSession> sessions,
  }) = _SecurityOverview;
  const SecurityOverview._();

  /// From JSON (the cached copy).
  factory SecurityOverview.fromJson(Map<String, dynamic> json) =>
      _$SecurityOverviewFromJson(json);

  /// Two-step verification is on.
  bool get totpEnabled => authenticators.any((a) => a.type == 'totp');

  /// The recovery codes authenticator, if any.
  Authenticator? get recoveryCodes =>
      authenticators.where((a) => a.type == 'recovery_codes').firstOrNull;
}
