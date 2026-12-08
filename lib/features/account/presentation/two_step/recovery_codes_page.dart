import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth_sheet.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/codes_grid.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/recovery_codes_cubit.dart';

/// Recovery codes, a page sheet: the unused codes with Copy, and "Get new
/// codes" (the old ones stop working). Reads [RecoveryCodesCubit].
class RecoveryCodesPage extends StatelessWidget {
  /// Creates the page.
  const RecoveryCodesPage({required this.hasPassword, super.key});

  /// The account has a usable password ("confirm it's you").
  final bool hasPassword;

  static const _placeholder = [
    '00000000', '00000000', '00000000', '00000000', '00000000', //
    '00000000', '00000000', '00000000', '00000000', '00000000',
  ];

  Future<void> _reauth(BuildContext context, RecoveryCodesState s) async {
    final cubit = context.read<RecoveryCodesCubit>();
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

  Future<void> _regenerate(BuildContext context) async {
    final t = Translations.of(context);
    final cubit = context.read<RecoveryCodesCubit>();
    final yes = await HActionSheet.show<bool>(
      context,
      title: t.security.newCodesTitle,
      message: t.security.newCodesBody,
      cancelLabel: t.common.cancel,
      actions: [
        HSheetAction(
          label: t.security.newCodes,
          value: true,
          destructive: true,
        ),
      ],
    );
    if (yes ?? false) await cubit.regenerate();
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final st = t.security;
    final cubit = context.read<RecoveryCodesCubit>();
    final s = context.watch<RecoveryCodesCubit>().state;
    final codes = s.codes;
    return MultiBlocListener(
      listeners: [
        BlocListener<RecoveryCodesCubit, RecoveryCodesState>(
          listenWhen: (a, b) =>
              b.reauth != null && a.reauth?.seq != b.reauth!.seq,
          listener: (context, s) => unawaited(_reauth(context, s)),
        ),
        BlocListener<RecoveryCodesCubit, RecoveryCodesState>(
          listenWhen: (a, b) => a.noticeSeq != b.noticeSeq,
          listener: (context, s) {
            final f = s.actionFailure;
            if (f != null) {
              HToast.error(context, failureMessage(f, t));
            } else {
              HHaptics.success().ignore();
              HToast.success(context, st.newCodesToast);
            }
          },
        ),
      ],
      child: HScaffold(
        appBar: HAppBar(
          title: st.recoveryCodes,
          showBack: false,
          leading: HIconButton(
            icon: HIcons.close,
            semanticsLabel: t.common.close,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: ListView(
          padding: HSpace.page,
          children: [
            HText(st.codesExplain, tone: HTextTone.secondary),
            HSpace.gap4,
            if (s.loading)
              const HSkeleton(
                enabled: true,
                child: CodesGrid(codes: _placeholder),
              )
            else if (codes != null && codes.unusedCodes.isNotEmpty) ...[
              HText(
                st.codesLeftOf(
                  n: codes.unusedCodeCount,
                  total: codes.totalCodeCount,
                ),
                style: HTextStyle.labelSm,
                tone: HTextTone.secondary,
              ),
              HSpace.gap2,
              CodesGrid(codes: codes.unusedCodes),
            ] else
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.info,
                  tone: HTone.neutral,
                  title: switch (s.loadFailure) {
                    NotFound() || null => st.noCodes,
                    _ => st.codesFailed,
                  },
                  message: switch (s.loadFailure) {
                    null || NotFound() => null,
                    final f => failureMessage(f, t),
                  },
                  actionLabel:
                      s.loadFailure is NotFound || s.loadFailure == null
                      ? null
                      : t.common.retry,
                  onAction: () => unawaited(cubit.start()),
                ),
              ),
            HSpace.gap6,
            HButton.outline(
              label: st.newCodes,
              icon: HIcons.refresh,
              loading: s.regenerating,
              onPressed: s.loading || s.regenerating
                  ? null
                  : () => unawaited(_regenerate(context)),
            ),
          ],
        ),
      ),
    );
  }
}
