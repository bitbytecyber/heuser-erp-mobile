import 'dart:async';

import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth_sheet.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/codes_grid.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/totp_setup_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

/// "Turn on two-step verification", a page sheet: add the key to an
/// authenticator app (copy it, or open the app with the `otpauth://` link),
/// type the 6-digit code, then keep the recovery codes. Reads
/// [TotpSetupCubit].
class TotpSetupPage extends StatelessWidget {
  /// Creates the page. [hasPassword] picks how "confirm it's you" asks.
  const TotpSetupPage({required this.hasPassword, super.key});

  /// The account has a usable password.
  final bool hasPassword;

  static const _placeholder = TotpSetup(
    secret: 'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA',
    totpUrl: 'otpauth://totp/x',
  );

  /// `ABCD EFGH …`: the secret in groups of four.
  static String grouped(String secret) => [
    for (var i = 0; i < secret.length; i += 4)
      secret.substring(i, i + 4 > secret.length ? secret.length : i + 4),
  ].join(' ');

  Future<void> _reauth(BuildContext context, TotpSetupState s) async {
    final cubit = context.read<TotpSetupCubit>();
    final answer = await ReauthSheet.show(
      context,
      prompt: s.reauth!,
      hasPassword: hasPassword,
    );
    if (answer == null) {
      cubit.cancelReauth();
    } else {
      await cubit.reauthenticate(answer);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final st = t.security;
    final s = context.watch<TotpSetupCubit>().state;
    final done = s.step == TotpStep.codes;
    return BlocListener<TotpSetupCubit, TotpSetupState>(
      listenWhen: (a, b) =>
          b.reauth != null && a.reauth?.seq != b.reauth!.seq ||
          a.step != b.step,
      listener: (context, s) {
        if (s.step == TotpStep.codes) {
          HHaptics.success().ignore();
          return;
        }
        unawaited(_reauth(context, s));
      },
      child: HScaffold(
        appBar: HAppBar(
          title: st.twoStepTitle,
          showBack: false,
          leading: done
              ? null
              : HIconButton(
                  icon: HIcons.close,
                  semanticsLabel: t.common.cancel,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
        ),
        body: ListView(
          padding: HSpace.page,
          children: switch (s) {
            TotpSetupState(loading: true) => [
              HSkeleton(
                enabled: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _pair(context, s.copyWith(setup: _placeholder)),
                ),
              ),
            ],
            TotpSetupState(:final loadFailure?) => [
              HEmptyState(
                compact: true,
                icon: HIcons.warning,
                tone: HTone.warning,
                title: st.setupFailed,
                message: failureMessage(loadFailure, t),
                actionLabel: t.common.retry,
                onAction: () =>
                    unawaited(context.read<TotpSetupCubit>().start()),
              ),
            ],
            TotpSetupState(step: TotpStep.codes) => _codes(context, s),
            _ => _pair(context, s),
          },
        ),
      ),
    );
  }

  List<Widget> _pair(BuildContext context, TotpSetupState s) {
    final t = Translations.of(context);
    final st = t.security;
    final setup = s.setup!;
    final codeError = switch (s.codeFailure) {
      null => null,
      Validation(code: TotpSetupCubit.codeExpired) => st.codeExpired,
      final Validation v => v.fieldErrors['code'] ?? v.message ?? st.wrongCode,
      final f => failureMessage(f, t),
    };
    return [
      HText(st.step1, style: HTextStyle.titleMd),
      HSpace.gap1,
      HText(st.step1Body, tone: HTextTone.secondary),
      HSpace.gap3,
      HCard(
        elevation: HCardElevation.flat,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HText(
              st.setupKey,
              style: HTextStyle.labelSm,
              tone: HTextTone.secondary,
            ),
            HSpace.gap1,
            HText(
              grouped(setup.secret),
              style: HTextStyle.mono,
              weight: FontWeight.w600,
              semanticsLabel: setup.secret.split('').join(' '),
            ),
            HSpace.gap3,
            Wrap(
              spacing: HSpace.x2,
              runSpacing: HSpace.x2,
              children: [
                HButton.tonal(
                  label: st.copyKey,
                  icon: HIcons.copy,
                  size: HButtonSize.sm,
                  expand: false,
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: setup.secret));
                    if (!context.mounted) return;
                    HToast.success(context, st.copied);
                  },
                ),
                HButton.ghost(
                  label: st.openApp,
                  icon: HIcons.share,
                  size: HButtonSize.sm,
                  onPressed: () => unawaited(_openApp(context, setup.totpUrl)),
                ),
              ],
            ),
          ],
        ),
      ),
      HSpace.gap6,
      HText(st.step2, style: HTextStyle.titleMd),
      HSpace.gap1,
      HText(st.step2Body, tone: HTextTone.secondary),
      HSpace.gap3,
      // A refused code empties the boxes and keeps the keyboard up.
      HOtpField(
        key: ValueKey(s.attempts),
        length: 6,
        autofocus: s.attempts > 0,
        semanticsLabel: st.codeLabel,
        error: codeError,
        onCompleted: (code) =>
            unawaited(context.read<TotpSetupCubit>().activate(code)),
      ),
      if (s.activating) ...[HSpace.gap3, const Center(child: HSpinner())],
    ];
  }

  Future<void> _openApp(BuildContext context, String url) async {
    final st = Translations.of(context).security;
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    ).catchError((Object _) => false);
    if (!opened && context.mounted) HToast.error(context, st.noAuthenticator);
  }

  List<Widget> _codes(BuildContext context, TotpSetupState s) {
    final st = Translations.of(context).security;
    final codes = s.codes?.unusedCodes ?? const <String>[];
    return [
      const Center(
        child: HIcon(
          HIcons.checkCircle,
          size: HIconSize.xl,
          tone: HTextTone.success,
        ),
      ),
      HSpace.gap3,
      HText(st.turnedOn, style: HTextStyle.headlineSm, align: TextAlign.center),
      HSpace.gap2,
      HText(
        codes.isEmpty ? st.codesLater : st.codesBody,
        tone: HTextTone.secondary,
        align: TextAlign.center,
      ),
      HSpace.gap4,
      if (codes.isNotEmpty) CodesGrid(codes: codes),
      HSpace.gap6,
      HButton.filled(
        label: st.savedThem,
        onPressed: () => Navigator.of(context).pop(true),
      ),
    ];
  }
}
