import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth_sheet.dart';
import 'package:heuser_erp_mobile/features/account/presentation/security/device_rows.dart';
import 'package:heuser_erp_mobile/features/account/presentation/security/security_bloc.dart';
import 'package:heuser_erp_mobile/features/account/presentation/security/security_cards.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Security: the scorecard, password, two-step verification and the
/// signed-in devices. Reads [SecurityBloc].
class SecurityPage extends StatelessWidget {
  /// Creates the page. The callbacks open the sub-pages and resolve once
  /// they close (the page then re-reads).
  const SecurityPage({
    required this.onPassword,
    required this.onSetUpTwoStep,
    required this.onRecoveryCodes,
    super.key,
  });

  /// Change or set the password.
  final Future<void> Function() onPassword;

  /// Turn on two-step verification.
  final Future<void> Function() onSetUpTwoStep;

  /// See or renew the recovery codes.
  final Future<void> Function() onRecoveryCodes;

  static const _placeholder = SecurityOverview(
    sessions: [
      SignedInSession(
        id: 0,
        isCurrent: true,
        userAgent: 'HeuserApp/1.0 iOS/18',
      ),
      SignedInSession(id: 1, userAgent: 'Mozilla/5.0 (Windows) Chrome/120'),
    ],
  );

  Future<void> _then(BuildContext context, Future<void> Function() open) async {
    final bloc = context.read<SecurityBloc>();
    await open();
    bloc.add(const SecurityEvent.refreshed());
  }

  Future<void> _confirm(
    BuildContext context, {
    required String title,
    required String message,
    required String action,
    required SecurityEvent event,
  }) async {
    final t = Translations.of(context);
    final bloc = context.read<SecurityBloc>();
    final yes = await HActionSheet.show<bool>(
      context,
      title: title,
      message: message,
      cancelLabel: t.common.cancel,
      actions: [HSheetAction(label: action, value: true, destructive: true)],
    );
    if (yes ?? false) bloc.add(event);
  }

  Future<void> _reauth(BuildContext context, SecurityReady s) async {
    final bloc = context.read<SecurityBloc>();
    final answer = await ReauthSheet.show(
      context,
      prompt: s.reauth!,
      hasPassword: s.overview.hasUsablePassword,
      onSetPassword: () => unawaited(_then(context, onPassword)),
    );
    bloc.add(
      answer == null
          ? const SecurityEvent.reauthCancelled()
          : SecurityEvent.reauthenticated(answer),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<SecurityBloc>();
    return MultiBlocListener(
      listeners: [
        BlocListener<SecurityBloc, SecurityState>(
          listenWhen: (a, b) =>
              b is SecurityReady &&
              b.notice != null &&
              (a is! SecurityReady || a.noticeSeq != b.noticeSeq),
          listener: (context, state) {
            final s = state as SecurityReady;
            final st = t.security;
            switch (s.notice!) {
              case SecurityNotice.sessionEnded:
                HHaptics.success().ignore();
                HToast.success(context, st.sessionEnded);
              case SecurityNotice.othersEnded:
                HHaptics.success().ignore();
                HToast.success(context, st.othersEnded);
              case SecurityNotice.totpDisabled:
                HToast.success(context, st.totpDisabled);
              case SecurityNotice.failed:
                HHaptics.error().ignore();
                HToast.error(context, failureMessage(s.actionFailure!, t));
            }
          },
        ),
        BlocListener<SecurityBloc, SecurityState>(
          listenWhen: (a, b) =>
              b is SecurityReady &&
              b.reauth != null &&
              (a is! SecurityReady || a.reauth?.seq != b.reauth!.seq),
          listener: (context, s) =>
              unawaited(_reauth(context, s as SecurityReady)),
        ),
      ],
      child: BlocBuilder<SecurityBloc, SecurityState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.security.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const SecurityEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! SecurityReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            SecurityLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            SecurityFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.security.loadFailed,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => bloc.add(const SecurityEvent.refreshed()),
                ),
              ),
            ],
            SecurityReady(:final overview, :final busy) => [
              _body(context, overview, busy: busy),
            ],
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, SecurityOverview o, {String? busy}) {
    final t = Translations.of(context).security;
    final others = o.sessions.where((s) => !s.isCurrent).length;
    final sessions = [...o.sessions]
      ..sort((a, b) => a.isCurrent == b.isCurrent ? 0 : (a.isCurrent ? -1 : 1));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecurityScore(overview: o),
        HSpace.gap4,
        PasswordCard(
          hasPassword: o.hasUsablePassword,
          onPassword: () => unawaited(_then(context, onPassword)),
        ),
        HSpace.gap4,
        TwoStepCard(
          overview: o,
          busy: busy == 'totp',
          onSetUp: () => unawaited(_then(context, onSetUpTwoStep)),
          onCodes: () => unawaited(_then(context, onRecoveryCodes)),
          onTurnOff: () => unawaited(
            _confirm(
              context,
              title: t.turnOffTitle,
              message: t.turnOffBody,
              action: t.turnOff,
              event: const SecurityEvent.disableTotp(),
            ),
          ),
        ),
        HSpace.gap4,
        SectionCard(
          title: t.devicesTitle,
          lead: HText(t.devicesBody, tone: HTextTone.secondary),
          rows: [
            for (final s in sessions)
              DeviceRow(
                session: s,
                busy: busy == 'session:${s.id}',
                onEnd: () => unawaited(
                  _confirm(
                    context,
                    title: t.endTitle,
                    message: t.endBody,
                    action: t.signOutDevice,
                    event: SecurityEvent.endSession(s.id),
                  ),
                ),
              ),
            if (others > 1)
              Padding(
                padding: const EdgeInsets.all(HSpace.x3),
                child: HButton.outline(
                  label: t.signOutOthers,
                  icon: HIcons.logout,
                  loading: busy == 'others',
                  onPressed: busy == 'others'
                      ? null
                      : () => unawaited(
                          _confirm(
                            context,
                            title: t.endOthersTitle,
                            message: t.endOthersBody(n: others),
                            action: t.signOutOthers,
                            event: const SecurityEvent.endOthers(),
                          ),
                        ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
