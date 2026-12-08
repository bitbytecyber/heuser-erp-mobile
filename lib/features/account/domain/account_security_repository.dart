import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';

/// Password, two-step verification and signed-in devices of the signed-in
/// account. A sensitive call on a stale login fails with
/// `Failure.reauthenticationRequired`; confirm with [reauthenticate] and
/// retry once.
abstract interface class AccountSecurityRepository {
  /// The cached overview, or `null`.
  Future<SecurityOverview?> cached({required int userId});

  /// Password state, authenticators and sessions; a success is cached.
  Future<Result<SecurityOverview>> fetch({required int userId});

  /// A fresh TOTP secret and its `otpauth://` URL (TOTP must be off).
  Future<Result<TotpSetup>> totpSetup();

  /// Switches TOTP on with a code from the authenticator app.
  Future<Result<void>> activateTotp(String code);

  /// Switches TOTP off.
  Future<Result<void>> deactivateTotp();

  /// The unused recovery codes.
  Future<Result<RecoveryCodes>> recoveryCodes();

  /// Replaces the recovery codes with a new set.
  Future<Result<RecoveryCodes>> regenerateRecoveryCodes();

  /// Signs the given sessions out; answers with the sessions left.
  Future<Result<List<SignedInSession>>> endSessions(List<int> ids);

  /// Confirms the user with their [password], or an authenticator / recovery
  /// [code].
  Future<Result<void>> reauthenticate({String? password, String? code});
}
