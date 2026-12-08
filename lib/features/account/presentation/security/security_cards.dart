import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/presentation/security/device_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:intl/intl.dart';

/// The scorecard at the top: password, two-step and devices as three
/// figures, each with its word.
class SecurityScore extends StatelessWidget {
  /// Creates the strip.
  const SecurityScore({required this.overview, super.key});

  /// What to sum up.
  final SecurityOverview overview;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).security;
    final o = overview;
    Widget fact(String figure, String label, {required bool good}) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText(
            figure,
            style: HTextStyle.figure,
            weight: FontWeight.w700,
            tone: good ? HTextTone.primary : HTextTone.warning,
            maxLines: 1,
          ),
          HText(label, style: HTextStyle.labelSm, tone: HTextTone.secondary),
        ],
      ),
    );
    return HCard(
      elevation: HCardElevation.flat,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          fact(
            o.hasUsablePassword ? t.set : t.notSet,
            t.passwordTitle,
            good: o.hasUsablePassword,
          ),
          HSpace.hgap3,
          fact(
            o.totpEnabled ? t.on : t.off,
            t.twoStepShort,
            good: o.totpEnabled,
          ),
          HSpace.hgap3,
          fact(
            '${o.sessions.length}',
            t.devicesShort(n: o.sessions.length),
            good: true,
          ),
        ],
      ),
    );
  }
}

/// Password: what it is for, and Change / Set.
class PasswordCard extends StatelessWidget {
  /// Creates the card.
  const PasswordCard({
    required this.hasPassword,
    required this.onPassword,
    super.key,
  });

  /// The account has a usable password.
  final bool hasPassword;

  /// Opens change / set password.
  final VoidCallback onPassword;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).security;
    return SectionCard(
      title: t.passwordTitle,
      lead: HText(
        hasPassword ? t.passwordBody : t.noPasswordBody,
        tone: HTextTone.secondary,
      ),
      rows: [
        Padding(
          padding: const EdgeInsets.all(HSpace.x3),
          child: HButton.tonal(
            label: hasPassword ? t.changePassword : t.setPassword,
            icon: HIcons.lock,
            onPressed: onPassword,
          ),
        ),
      ],
    );
  }
}

/// Two-step verification: off → Set up; on → since when, the recovery
/// codes left, and Turn off.
class TwoStepCard extends StatelessWidget {
  /// Creates the card.
  const TwoStepCard({
    required this.overview,
    required this.busy,
    required this.onSetUp,
    required this.onCodes,
    required this.onTurnOff,
    super.key,
  });

  /// The overview.
  final SecurityOverview overview;

  /// Turning it off is in flight.
  final bool busy;

  /// Opens the setup sheet.
  final VoidCallback onSetUp;

  /// Opens the recovery codes.
  final VoidCallback onCodes;

  /// Turn it off (the page confirms first).
  final VoidCallback onTurnOff;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).security;
    final on = overview.totpEnabled;
    final totp = overview.authenticators
        .where((a) => a.type == 'totp')
        .firstOrNull;
    final since = sessionTime(totp?.createdAt);
    final codes = overview.recoveryCodes;
    return SectionCard(
      title: t.twoStepTitle,
      lead: HText(
        on ? t.twoStepOnBody : t.twoStepOffBody,
        tone: HTextTone.secondary,
      ),
      rows: [
        if (!on)
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: HButton.filled(
              label: t.setUp,
              icon: HIcons.shield,
              onPressed: onSetUp,
            ),
          )
        else ...[
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: Row(
              children: [
                const HIcon(HIcons.checkCircle, tone: HTextTone.success),
                HSpace.hgap2,
                Expanded(
                  child: HText(
                    since == null
                        ? t.authenticatorApp
                        : t.onSince(
                            date: DateFormat('d MMM yyyy').format(since),
                          ),
                    style: HTextStyle.titleSm,
                  ),
                ),
              ],
            ),
          ),
          HListTile(
            icon: HIcons.copy,
            tone: HTone.neutral,
            title: t.recoveryCodes,
            additionalInfo: codes?.unusedCodeCount == null
                ? null
                : t.codesLeft(n: codes!.unusedCodeCount!),
            onTap: onCodes,
          ),
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: HButton.ghost(
              label: t.turnOff,
              loading: busy,
              onPressed: busy ? null : onTurnOff,
            ),
          ),
        ],
      ],
    );
  }
}
