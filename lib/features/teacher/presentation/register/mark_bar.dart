import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/mark_style.dart';

/// A row's marks as one radio group of equal cells, 48 high, so a thumb
/// lands on them without looking. The chosen cell takes its mark's tint;
/// every cell keeps the same size and border, so nothing moves as you mark.
/// Above 1.3× text the cells wrap instead of sharing the width.
class MarkBar extends StatelessWidget {
  /// Creates the bar.
  const MarkBar({
    required this.choices,
    required this.selected,
    required this.onSelect,
    required this.semanticsLabel,
    this.labels = const {},
    super.key,
  });

  /// The marks offered, in order.
  final List<MarkState> choices;

  /// The mark on the row now.
  final MarkState? selected;

  /// Called with a newly chosen mark; `null` reads only.
  final ValueChanged<MarkState>? onSelect;

  /// "Mark for Ahmed Abbasi".
  final String semanticsLabel;

  /// Labels replacing the default for a mark ("Came back").
  final Map<MarkState, String> labels;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final wide = MediaQuery.textScalerOf(context).scale(1) <= 1.3;
    final cells = [
      for (final m in choices)
        _Cell(
          label: labels[m] ?? markLabel(t, m),
          mark: m,
          on: m == selected,
          onTap: onSelect == null || m == selected
              ? null
              : () {
                  unawaited(HHaptics.selection());
                  onSelect!(m);
                },
        ),
    ];
    return Semantics(
      container: true,
      label: semanticsLabel,
      child: wide
          ? Row(
              children: [
                for (final (i, c) in cells.indexed) ...[
                  if (i > 0) HSpace.hgap2,
                  Expanded(child: c),
                ],
              ],
            )
          : Wrap(spacing: HSpace.x2, runSpacing: HSpace.x2, children: cells),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.label,
    required this.mark,
    required this.on,
    required this.onTap,
  });

  final String label;
  final MarkState mark;
  final bool on;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final (fill, ink) = markColors(h.colors, mark);
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: on,
      child: HPressable(
        onPressed: onTap,
        haptic: false,
        enabled: onTap != null || on,
        semanticsLabel: label,
        excludeChildSemantics: true,
        builder: (context, s) => AnimatedContainer(
          duration: h.motion.fast,
          constraints: const BoxConstraints(minHeight: HSpace.x12),
          padding: const EdgeInsets.symmetric(
            horizontal: HSpace.x2,
            vertical: HSpace.x2,
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: on ? fill : h.colors.surfaceRaised,
            borderRadius: BorderRadius.circular(HRadius.sm),
            border: Border.all(color: on ? ink : h.colors.outlineSoft),
          ),
          child: HText(
            label,
            style: HTextStyle.labelLg,
            color: on ? ink : h.colors.textSecondary,
            align: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
