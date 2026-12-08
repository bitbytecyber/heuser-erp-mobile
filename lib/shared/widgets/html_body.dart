import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/format/html_text.dart';
import 'package:url_launcher/url_launcher.dart';

/// Sanitized HTML as readable text: paragraphs, list items with their
/// marker, bold runs, and links underlined in the brand colour (each link
/// is also a button under the text, so it can be opened).
class HtmlBody extends StatelessWidget {
  /// Creates the body.
  const HtmlBody(this.html, {super.key});

  /// The sanitized HTML.
  final String html;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final blocks = htmlToBlocks(html);
    final base = h.type.bodyMd.copyWith(color: h.colors.textPrimary);
    final links = [for (final b in blocks) ...b.links];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, b) in blocks.indexed) ...[
          if (i > 0) HSpace.gap2,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (b.bullet != null) ...[
                HText(b.bullet!, tone: HTextTone.secondary, tabular: true),
                HSpace.hgap2,
              ],
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: base,
                    children: [
                      for (final r in b.runs)
                        TextSpan(
                          text: r.text,
                          style: base.copyWith(
                            fontWeight: r.bold ? FontWeight.w700 : null,
                            color: r.href == null ? null : h.colors.brand,
                            decoration: r.href == null
                                ? null
                                : TextDecoration.underline,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
        for (final l in links)
          if (Uri.tryParse(l.href!)?.hasScheme ?? false)
            Align(
              alignment: Alignment.centerLeft,
              child: HButton.ghost(
                label: l.text.trim().isEmpty ? l.href! : l.text.trim(),
                icon: HIcons.share,
                size: HButtonSize.sm,
                onPressed: () => unawaited(
                  launchUrl(
                    Uri.parse(l.href!),
                    mode: LaunchMode.externalApplication,
                  ).catchError((Object _) => false),
                ),
              ),
            ),
      ],
    );
  }
}
