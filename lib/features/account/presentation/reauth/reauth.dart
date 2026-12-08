import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';

part 'reauth.freezed.dart';

/// The student's answer to "confirm it's you".
@freezed
sealed class ReauthAnswer with _$ReauthAnswer {
  /// Their account password.
  const factory ReauthAnswer.password(String password) = ReauthWithPassword;

  /// A code from the authenticator app, or a recovery code.
  const factory ReauthAnswer.code(String code) = ReauthWithCode;
}

/// A request to confirm the user before an action is retried: allauth's
/// [flows], and why the last answer was refused ([error]). [seq] changes
/// every time the page should ask.
@freezed
abstract class ReauthPrompt with _$ReauthPrompt {
  /// Creates the prompt.
  const factory ReauthPrompt({
    @Default(<String>[]) List<String> flows,
    Failure? error,
    @Default(0) int seq,
  }) = _ReauthPrompt;
  const ReauthPrompt._();

  /// The password can confirm the user.
  bool get byPassword => flows.isEmpty || flows.contains('reauthenticate');

  /// An authenticator or recovery code can confirm the user.
  bool get byCode => flows.contains('mfa_reauthenticate');
}
