import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_cubit.dart';

/// The child on screen, as an [HContextSwitch]: a tap lists every Ward and
/// switches the whole portal to the one chosen. With one Ward it is a plain
/// label. Reads [WardCubit].
class WardSwitch extends StatelessWidget {
  /// Creates the switch.
  const WardSwitch({this.tone = HContextSwitchTone.surface, super.key});

  /// On the page or on the band.
  final HContextSwitchTone tone;

  /// "AS Level · 2026-27", or "Left college · read only".
  static String captionOf(Ward w, Translations t) {
    if (!w.canAct) return t.parent.ward.leftCaption;
    final parts = [?w.program, ?w.year];
    return parts.length == 2
        ? t.parent.ward.caption(program: parts[0], year: parts[1])
        : parts.join();
  }

  Future<void> _choose(BuildContext context, WardReady s) async {
    final t = Translations.of(context);
    final cubit = context.read<WardCubit>();
    final id = await HActionSheet.show<int>(
      context,
      title: t.parent.ward.chooseTitle,
      message: t.parent.ward.chooseMessage,
      cancelLabel: t.common.cancel,
      actions: [
        for (final w in s.wards)
          HSheetAction(
            label: w.canAct ? w.name : t.parent.ward.leftOption(name: w.name),
            value: w.id,
            icon: w.id == s.selected.id ? HIcons.check : null,
          ),
      ],
    );
    if (id != null) {
      unawaited(HHaptics.selection());
      unawaited(cubit.select(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocBuilder<WardCubit, WardState>(
      builder: (context, s) => switch (s) {
        WardReady(:final selected, :final wards) => HContextSwitch(
          title: selected.name,
          caption: captionOf(selected, t),
          avatarName: selected.name,
          tone: tone,
          semanticsHint: t.parent.ward.switchHint,
          onPressed: wards.length > 1
              ? () => unawaited(_choose(context, s))
              : null,
        ),
        _ => const SizedBox.shrink(),
      },
    );
  }
}
