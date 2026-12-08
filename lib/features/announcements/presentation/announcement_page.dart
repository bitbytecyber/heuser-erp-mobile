import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/announcement_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/widgets/html_body.dart';
import 'package:url_launcher/url_launcher.dart';

/// One announcement, read only: the title, who wrote it and when, who it
/// went to, the message and its attachments (each opens in the system
/// viewer). Reads `ReadCubit<Announcement>`; [listed] (from the list)
/// titles it while loading.
class AnnouncementPage extends StatelessWidget {
  /// Creates the page.
  const AnnouncementPage({required this.listed, super.key});

  /// The announcement as listed.
  final Announcement listed;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return ReadPage<Announcement>(
      title: t.announcements.readTitle,
      failedTitle: t.announcements.readFailed,
      placeholder: listed.copyWith(
        body: listed.body.isEmpty
            ? '<p>The message as it was sent, a paragraph or two.</p>'
            : listed.body,
      ),
      builder: (context, a) => [_Body(a)],
    );
  }
}

class _Body extends StatelessWidget {
  const _Body(this.a);

  final Announcement a;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final x = t.announcements;
    final priority = AnnouncementLabels.priority(a.priority, t);
    final byline = [
      if (a.createdBy?.name case final n? when n.isNotEmpty) x.by(name: n),
      ?AnnouncementLabels.when(a),
    ].join(' · ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(a.title, style: HTextStyle.headlineSm),
        HSpace.gap2,
        Wrap(
          spacing: HSpace.x2,
          runSpacing: HSpace.x1,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            HStatusPill(
              AnnouncementLabels.status(a.status, t),
              tone: AnnouncementLabels.statusTone(a.status),
            ),
            if (priority != null)
              HStatusPill(
                priority,
                tone: a.priority == 'urgent' ? HTone.danger : HTone.warning,
              ),
            if (byline.isNotEmpty)
              HText(
                byline,
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
          ],
        ),
        HSpace.gap2,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HIcon(
              HIcons.family,
              size: HIconSize.sm,
              tone: HTextTone.secondary,
            ),
            HSpace.hgap2,
            Expanded(
              child: HText(
                AnnouncementLabels.audience(a, t),
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
            ),
          ],
        ),
        HSpace.gap4,
        HCard(
          elevation: HCardElevation.flat,
          child: a.body.trim().isEmpty
              ? HText(x.noMessage, tone: HTextTone.tertiary)
              : HtmlBody(a.body),
        ),
        if (a.attachments.isNotEmpty) ...[
          HSpace.gap4,
          HText(
            x.attachments(n: a.attachments.length),
            style: HTextStyle.titleSm,
          ),
          HSpace.gap2,
          HCard(
            elevation: HCardElevation.flat,
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, f) in a.attachments.indexed) ...[
                  if (i > 0) const HDivider(),
                  HListTile(
                    icon: f.originalFilename.toLowerCase().endsWith('.pdf')
                        ? HIcons.pdf
                        : f.source == 'gallery'
                        ? HIcons.photo
                        : HIcons.file,
                    title: f.originalFilename.isEmpty
                        ? x.attachment
                        : f.originalFilename,
                    onTap: () => unawaited(_open(f.url)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    ).catchError((Object _) => false);
  }
}
