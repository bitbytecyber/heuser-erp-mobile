import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/app/security/app_lock_cubit.dart';
import 'package:heuser_erp_mobile/app/theme/theme_cubit.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_user.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:heuser_erp_mobile/features/me/presentation/widgets/portal_switch.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Profile tab, iOS Settings style: identity, grouped account / security /
/// about sections, and a destructive sign-out row confirmed by an action
/// sheet.
class ProfilePage extends StatelessWidget {
  /// Creates the page.
  const ProfilePage({
    required this.onAppearance,
    this.onPassword,
    this.header,
    this.sections = const [],
    this.onRefresh,
    this.unsentWarning,
    super.key,
  });

  /// Work still on the phone that signing out would delete (a teacher's
  /// unsent registers and marks), as a sentence; `null` when nothing waits.
  /// Asked before the sign-out sheet, which then warns instead.
  final Future<String?> Function()? unsentWarning;

  /// Opens the appearance page.
  final VoidCallback onAppearance;

  /// Opens change / set password; `null` hides the row (the student's is
  /// on the Security page).
  final VoidCallback? onPassword;

  /// Replaces the identity row at the top (the student's ID card).
  final Widget? header;

  /// Portal-specific sections above the account ones (the student's Fees).
  final List<Widget> sections;

  /// Pull to refresh, when [header] or [sections] load data.
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final user = context.select<AuthBloc, AuthUser?>((b) => b.state.userOrNull);
    final preset = context.select<ThemeCubit, String>(
      (c) => c.state.resolved.preset.label,
    );
    return HLargeTitleScaffold(
      title: t.profile.title,
      showBack: false,
      grouped: true,
      padding: const EdgeInsets.only(top: HSpace.x2, bottom: HSpace.x6),
      onRefresh: onRefresh,
      refreshLabel: onRefresh == null ? null : t.common.loading,
      children: [
        if (header != null)
          header!
        else if (user != null)
          _Identity(user: user),
        // The role switcher (nothing for a single-portal account).
        const Padding(
          padding: EdgeInsets.fromLTRB(
            HSpace.gutter,
            HSpace.x2,
            HSpace.gutter,
            0,
          ),
          child: PortalSwitch(),
        ),
        ...sections,
        HListSection(
          header: t.profile.account,
          children: [
            HListTile(
              icon: HIcons.palette,
              title: t.profile.appearance,
              additionalInfo: preset,
              onTap: onAppearance,
            ),
            if (onPassword != null)
              HListTile(
                icon: HIcons.lock,
                tone: HTone.neutral,
                title: (user?.hasUsablePassword ?? true)
                    ? t.profile.changePassword
                    : t.profile.setPassword,
                onTap: onPassword,
              ),
          ],
        ),
        const _AppLockSection(),
        HListSection(
          header: t.profile.about,
          children: [
            FutureBuilder<PackageInfo>(
              future: PackageInfo.fromPlatform(),
              builder: (context, snap) => HListTile(
                icon: HIcons.info,
                tone: HTone.info,
                title: t.app.name,
                additionalInfo: snap.hasData
                    ? '${snap.data!.version} (${snap.data!.buildNumber})'
                    : null,
                showChevron: false,
              ),
            ),
          ],
        ),
        HListSection(
          hasLeading: false,
          children: [
            HListTile(
              title: t.common.signOut,
              destructive: true,
              showChevron: false,
              onTap: () => _confirmSignOut(context, t),
            ),
          ],
        ),
      ].hStaggered(context),
    );
  }

  Future<void> _confirmSignOut(BuildContext context, Translations t) async {
    final unsent = await unsentWarning?.call();
    if (!context.mounted) return;
    final yes = await HActionSheet.show<bool>(
      context,
      title: unsent == null
          ? t.profile.signOutConfirmTitle
          : t.profile.signOutUnsentTitle,
      message: unsent ?? t.profile.signOutConfirmBody,
      cancelLabel: t.common.cancel,
      actions: [
        HSheetAction(
          label: unsent == null
              ? t.common.signOut
              : t.profile.signOutUnsentConfirm,
          value: true,
          icon: HIcons.logout,
          destructive: true,
        ),
      ],
    );
    if ((yes ?? false) && context.mounted) {
      context.read<AuthBloc>().add(const AuthEvent.signOutRequested());
    }
  }
}

/// Avatar, name and email at the top of the grouped list.
class _Identity extends StatelessWidget {
  const _Identity({required this.user});
  final AuthUser user;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HSpace.gutter,
        HSpace.x2,
        HSpace.gutter,
        HSpace.x4,
      ),
      child: Row(
        children: [
          HAvatar(name: user.displayName, size: HAvatarSize.lg),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(user.displayName, style: HTextStyle.headlineSm),
                HText(user.email, tone: HTextTone.secondary, maxLines: 1),
                if (!user.isEmailVerified) ...[
                  HSpace.gap2,
                  HStatusPill(
                    t.auth.verifyTitle,
                    tone: HTone.warning,
                    icon: HIcons.warning,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "App lock" switch, only on devices that can authenticate.
class _AppLockSection extends StatelessWidget {
  const _AppLockSection();

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final s = context.watch<AppLockCubit>().state;
    if (!s.supported) return const SizedBox.shrink();
    return HListSection(
      header: t.profile.security,
      footer: t.profile.appLockSub,
      children: [
        HListRow(
          child: HSwitch(
            label: t.profile.appLock,
            value: s.enabled,
            enabled: !s.busy,
            onChanged: (v) => context.read<AppLockCubit>().setEnabled(
              value: v,
              reason: t.lock.enableReason,
            ),
          ),
        ),
      ],
    );
  }
}
