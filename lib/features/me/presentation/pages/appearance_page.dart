import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/app/theme/theme_cubit.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// Profile → Appearance: colour mode and (when the admin allows) the preset.
class AppearancePage extends StatelessWidget {
  /// Creates the page.
  const AppearancePage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).appearance;
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final cubit = context.read<ThemeCubit>();
        final resolved = state.resolved;
        final canPick = resolved.userCanOverride;
        return HLargeTitleScaffold(
          title: t.title,
          grouped: true,
          backLabel: Translations.of(context).common.back,
          previousTitle: Translations.of(context).profile.title,
          padding: const EdgeInsets.only(top: HSpace.x2, bottom: HSpace.x6),
          children: [
            HListSection(
              header: t.modeTitle,
              hasLeading: false,
              children: [
                HListRow(
                  child: SizedBox(
                    width: double.infinity,
                    child: HSegmented<HThemeMode>(
                      segments: [
                        HSegment(value: HThemeMode.system, label: t.modeSystem),
                        HSegment(
                          value: HThemeMode.light,
                          label: t.modeLight,
                          icon: HIcons.lightMode,
                        ),
                        HSegment(
                          value: HThemeMode.dark,
                          label: t.modeDark,
                          icon: HIcons.darkMode,
                        ),
                      ],
                      value: state.pref.mode,
                      onChanged: cubit.chooseMode,
                    ),
                  ),
                ),
              ],
            ),
            HListSection(
              header: canPick
                  ? t.presetTitle
                  : '${t.presetTitle} · ${t.setByAdmin}',
              footer: canPick ? t.presetHint : t.presetLocked,
              children: [
                for (final preset in resolved.available)
                  HListTile(
                    leading: _Swatches(
                      scheme: preset.schemeFor(dark: state.data.isDark),
                    ),
                    title: preset.label,
                    subtitle: preset.description.isEmpty
                        ? null
                        : preset.description,
                    enabled: canPick,
                    showChevron: false,
                    trailing: preset.id == resolved.preset.id
                        ? const HIcon(HIcons.check, tone: HTextTone.brand)
                        : null,
                    onTap: canPick ? () => cubit.choosePreset(preset.id) : null,
                  ),
              ],
            ),
            if (canPick && state.pref.presetId != null)
              HListSection(
                hasLeading: false,
                children: [
                  HListTile(
                    title: t.resetPreset,
                    showChevron: false,
                    onTap: () => cubit.choosePreset(null),
                  ),
                ],
              ),
          ].hStaggered(context),
        );
      },
    );
  }
}

class _Swatches extends StatelessWidget {
  const _Swatches({required this.scheme});
  final HColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: HListTile.leadingSize,
      height: HListTile.leadingSize,
      padding: const EdgeInsets.all(HSpace.x1),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: HRadius.smAll,
        border: Border.all(color: context.h.colors.outlineSoft),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: HSpace.x1 / 2,
        children: [
          for (final color in [scheme.brand, scheme.brandSoft, scheme.accent])
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: HRadius.pillAll,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
