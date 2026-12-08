import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/components/buttons/h_pressable.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/theme/h_theme_data.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// One choice in an [HActionSheet].
class HSheetAction<T> {
  /// Creates an action.
  const HSheetAction({
    required this.label,
    required this.value,
    this.icon,
    this.destructive = false,
  });

  /// Label.
  final String label;

  /// Returned when chosen.
  final T value;

  /// Optional glyph.
  final IconData? icon;

  /// Drawn in the danger colour (delete, withdraw, sign out).
  final bool destructive;
}

/// A short list of choices that rises from the bottom, with a separate
/// Cancel card: the iOS action sheet, drawn in the H theme. Use it for "more"
/// menus, destructive confirmations and source pickers (camera / files).
class HActionSheet<T> extends StatelessWidget {
  /// The sheet body; present it with [show].
  const HActionSheet({
    required this.actions,
    required this.cancelLabel,
    this.title,
    this.message,
    super.key,
  });

  /// Optional title above the actions.
  final String? title;

  /// Optional explanation under the title.
  final String? message;

  /// The choices.
  final List<HSheetAction<T>> actions;

  /// Label of the cancel card.
  final String cancelLabel;

  /// Presents the sheet; resolves with the chosen action's value, or `null`
  /// when cancelled or dismissed.
  static Future<T?> show<T>(
    BuildContext context, {
    required List<HSheetAction<T>> actions,
    String? title,
    String? message,
    String cancelLabel = 'Cancel',
  }) {
    final h = context.h;
    unawaited(HHaptics.tap());
    return Navigator.of(context, rootNavigator: true).push<T>(
      CupertinoModalPopupRoute<T>(
        barrierColor: h.colors.overlay,
        builder: (_) => _Scoped(
          h: h,
          child: HActionSheet<T>(
            actions: actions,
            cancelLabel: cancelLabel,
            title: title,
            message: message,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    final card = BoxDecoration(
      color: c.surfaceRaised,
      borderRadius: HRadius.lgAll,
      boxShadow: h.elevation.overlay,
    );
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: HSpace.x2),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HSpace.x2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DecoratedBox(
              decoration: card,
              child: ClipRRect(
                borderRadius: HRadius.lgAll,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (title != null || message != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          HSpace.x4,
                          HSpace.x4,
                          HSpace.x4,
                          HSpace.x3,
                        ),
                        child: Column(
                          children: [
                            if (title != null)
                              HText(
                                title!,
                                style: HTextStyle.titleSm,
                                tone: HTextTone.secondary,
                                align: TextAlign.center,
                              ),
                            if (message != null) ...[
                              const SizedBox(height: 2),
                              HText(
                                message!,
                                style: HTextStyle.bodySm,
                                tone: HTextTone.secondary,
                                align: TextAlign.center,
                              ),
                            ],
                          ],
                        ),
                      ),
                    for (var i = 0; i < actions.length; i++) ...[
                      if (i > 0 || title != null || message != null)
                        SizedBox(
                          height: 0.5,
                          child: ColoredBox(color: c.divider),
                        ),
                      _ActionRow(
                        label: actions[i].label,
                        icon: actions[i].icon,
                        tone: actions[i].destructive
                            ? HTextTone.danger
                            : HTextTone.primary,
                        iconTone: actions[i].destructive
                            ? HTextTone.danger
                            : HTextTone.brand,
                        onTap: () =>
                            Navigator.of(context).pop(actions[i].value),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            HSpace.gap2,
            DecoratedBox(
              decoration: card,
              child: ClipRRect(
                borderRadius: HRadius.lgAll,
                child: _ActionRow(
                  label: cancelLabel,
                  tone: HTextTone.primary,
                  bold: true,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.label,
    required this.tone,
    required this.onTap,
    this.icon,
    this.iconTone,
    this.bold = false,
  });

  final String label;
  final IconData? icon;
  final HTextTone? iconTone;
  final HTextTone tone;
  final bool bold;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return HPressable(
      onPressed: onTap,
      pressedScale: 1,
      semanticsLabel: label,
      builder: (context, state) => ColoredBox(
        color: state.pressed ? c.surfaceAlt : const Color(0x00000000),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HSpace.x4,
              vertical: HSpace.x3,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[HIcon(icon!, tone: tone), HSpace.hgap2],
                Flexible(
                  child: HText(
                    label,
                    style: bold ? HTextStyle.titleLg : HTextStyle.bodyLg,
                    tone: tone,
                    align: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Scoped extends StatelessWidget {
  const _Scoped({required this.h, required this.child});
  final HThemeData h;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      HTheme.maybeOf(context) == null ? HTheme(data: h, child: child) : child;
}
