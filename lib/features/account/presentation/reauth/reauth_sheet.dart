import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth.dart';

/// "Confirm it's you": the password, or a code from the authenticator app
/// (or a recovery code) when two-step verification is on. An account with
/// no password and no authenticator is asked to set a password first.
abstract final class ReauthSheet {
  /// Shows the sheet; resolves with the answer, or `null` when closed.
  /// [onSetPassword] runs after the sheet closes when the student chose to
  /// set a password first.
  static Future<ReauthAnswer?> show(
    BuildContext context, {
    required ReauthPrompt prompt,
    required bool hasPassword,
    VoidCallback? onSetPassword,
  }) async {
    var setPassword = false;
    final answer = await HBottomSheet.show<ReauthAnswer>(
      context,
      builder: (_) => _Body(
        prompt: prompt,
        hasPassword: hasPassword,
        onSetPassword: () => setPassword = true,
      ),
    );
    if (setPassword) onSetPassword?.call();
    return answer;
  }
}

class _Body extends StatefulWidget {
  const _Body({
    required this.prompt,
    required this.hasPassword,
    required this.onSetPassword,
  });
  final ReauthPrompt prompt;
  final bool hasPassword;
  final VoidCallback onSetPassword;

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  final _password = TextEditingController();
  final _code = TextEditingController();
  late bool _useCode =
      widget.prompt.byCode && !(widget.prompt.byPassword && widget.hasPassword);
  String? _localError;

  @override
  void dispose() {
    _password.dispose();
    _code.dispose();
    super.dispose();
  }

  String? _serverError(String field) {
    final f = widget.prompt.error;
    if (f == null) return null;
    return fieldError(f, field) ??
        (f is Validation
            ? f.message
            : failureMessage(f, Translations.of(context)));
  }

  void _sendPassword() {
    final t = Translations.of(context).security;
    if (_password.text.isEmpty) {
      setState(() => _localError = t.passwordNeeded);
      return;
    }
    Navigator.of(context).pop(ReauthAnswer.password(_password.text));
  }

  void _sendCode() {
    final t = Translations.of(context).security;
    final code = _code.text.replaceAll(RegExp(r'\s'), '');
    if (code.length < 6) {
      setState(() => _localError = t.codeNeeded);
      return;
    }
    Navigator.of(context).pop(ReauthAnswer.code(code));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).security;
    final canPassword = widget.prompt.byPassword && widget.hasPassword;
    final canCode = widget.prompt.byCode;
    if (!canPassword && !canCode) {
      return HBottomSheet(
        title: t.reauthTitle,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HText(t.reauthNoPassword, tone: HTextTone.secondary),
            HSpace.gap4,
            HButton.filled(
              label: t.setPassword,
              onPressed: () {
                widget.onSetPassword();
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      );
    }
    return HBottomSheet(
      title: t.reauthTitle,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(
            _useCode ? t.reauthCodeBody : t.reauthPasswordBody,
            tone: HTextTone.secondary,
          ),
          HSpace.gap4,
          if (_useCode) ...[
            // A recovery code is 8 digits, an app code 6: a plain field.
            HTextField(
              controller: _code,
              label: t.codeLabel,
              hint: t.codeHint,
              keyboardType: TextInputType.number,
              autofocus: true,
              maxLength: 8,
              leadingIcon: HIcons.shield,
              autofillHints: const [AutofillHints.oneTimeCode],
              error: _localError ?? _serverError('code'),
              onSubmitted: (_) => _sendCode(),
            ),
            HSpace.gap4,
            HButton.filled(label: t.confirm, onPressed: _sendCode),
          ] else ...[
            HTextField(
              controller: _password,
              label: t.password,
              obscureText: true,
              autofocus: true,
              leadingIcon: HIcons.lock,
              autofillHints: const [AutofillHints.password],
              error: _localError ?? _serverError('password'),
              onSubmitted: (_) => _sendPassword(),
            ),
            HSpace.gap4,
            HButton.filled(label: t.confirm, onPressed: _sendPassword),
          ],
          if (canPassword && canCode) ...[
            HSpace.gap2,
            HButton.ghost(
              label: _useCode ? t.usePasswordInstead : t.useCodeInstead,
              onPressed: () => setState(() {
                _useCode = !_useCode;
                _localError = null;
              }),
            ),
          ],
        ],
      ),
    );
  }
}
