import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notice.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/widgets/html_body.dart';

/// The notice board: published notices for this account, newest first,
/// urgent and important ones marked. Reads `ReadCubit<NoticePage>`.
class NoticesPage extends StatelessWidget {
  /// Creates the page.
  const NoticesPage({super.key});

  static const _placeholder = NoticePage(
    results: [
      Notice(
        id: 0,
        title: 'A notice title',
        body: 'The first lines of the notice, as the college wrote it.',
        publishedAt: '2026-01-01',
      ),
      Notice(
        id: 1,
        title: 'A notice title',
        body: 'The first lines of the notice.',
        publishedAt: '2026-01-01',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final c = Translations.of(context).parent.college;
    return ReadPage<NoticePage>(
      title: c.noticesTitle,
      failedTitle: c.noticesFailed,
      placeholder: _placeholder,
      builder: (context, page) => page.results.isEmpty
          ? [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.bell,
                  title: c.noticesNone,
                ),
              ),
            ]
          : [
              for (final (i, n) in page.results.indexed) ...[
                if (i > 0) HSpace.gap3,
                _NoticeCard(n),
              ],
            ],
    );
  }
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard(this.n);
  final Notice n;

  @override
  Widget build(BuildContext context) {
    final c = Translations.of(context).parent.college;
    final pill = switch (n.priority) {
      'urgent' => (c.noticeUrgent, HTone.danger),
      'high' => (c.noticeHigh, HTone.info),
      _ => null,
    };
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (pill case (final label, final tone)) ...[
            HStatusPill(label, tone: tone),
            HSpace.gap2,
          ],
          HText(n.title, style: HTextStyle.titleMd),
          HText(
            isoDateLabel(n.publishedAt, 'EEE d MMM yyyy'),
            style: HTextStyle.labelSm,
            tone: HTextTone.secondary,
          ),
          HSpace.gap2,
          HtmlBody(n.body),
        ],
      ),
    );
  }
}
