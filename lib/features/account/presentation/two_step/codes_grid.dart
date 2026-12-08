import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// Recovery codes in two tabular columns on a flat card, with "Copy all".
class CodesGrid extends StatelessWidget {
  /// Creates the grid.
  const CodesGrid({required this.codes, super.key});

  /// The unused codes.
  final List<String> codes;

  /// `1234 5678`: easier to read out and type.
  static String spaced(String code) =>
      code.length == 8 ? '${code.substring(0, 4)} ${code.substring(4)}' : code;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).security;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HCard(
          elevation: HCardElevation.flat,
          child: Wrap(
            spacing: HSpace.x6,
            runSpacing: HSpace.x2,
            children: [
              for (final c in codes)
                HText(
                  spaced(c),
                  style: HTextStyle.mono,
                  weight: FontWeight.w600,
                  tabular: true,
                ),
            ],
          ),
        ),
        HSpace.gap3,
        HButton.tonal(
          label: t.copyCodes,
          icon: HIcons.copy,
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: codes.join('\n')));
            if (!context.mounted) return;
            HHaptics.success().ignore();
            HToast.success(context, t.copied);
          },
        ),
      ],
    );
  }
}
