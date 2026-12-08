import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// The notices emailed for a ladder step: one line per email (to you or a
/// parent, and whether it went); tapping opens the notice as sent.
class StepNotices extends StatelessWidget {
  /// Creates the list.
  const StepNotices({required this.notices, super.key});

  /// The step's emails.
  final List<StepNotice> notices;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HSpace.gap2,
        HText(t.notices, style: HTextStyle.labelMd, tone: HTextTone.secondary),
        for (final n in notices) _NoticeLine(n),
      ],
    );
  }
}

/// "Email to you · sent 5 Nov" (who it went to and its state).
String noticeLine(StepNotice n, Translations tr) {
  final t = tr.student.attendance;
  final who = n.audience == 'parent'
      ? t.noticeToParent(name: n.recipientName)
      : t.noticeToStudent;
  final state = switch (n.status) {
    'sent' => t.noticeSent(date: isoDateLabel(n.sentAt, 'd MMM')),
    'no_address' => t.noticeNoAddress,
    'failed' => t.noticeFailed,
    _ => t.noticeQueued,
  };
  return '${t.noticeTo(who: who)} · $state';
}

class _NoticeLine extends StatelessWidget {
  const _NoticeLine(this.notice);
  final StepNotice notice;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final line = noticeLine(notice, tr);
    return HPressable(
      pressedScale: 1,
      semanticsLabel: line,
      excludeChildSemantics: true,
      onPressed: () => unawaited(
        HBottomSheet.show<void>(
          context,
          builder: (_) => HBottomSheet(
            title: notice.subject,
            child: SingleChildScrollView(child: HText(notice.body)),
          ),
        ),
      ),
      builder: (context, state) => Padding(
        padding: const EdgeInsets.symmetric(vertical: HSpace.x1),
        child: Row(
          children: [
            HIcon(
              HIcons.mail,
              size: HIconSize.sm,
              tone: state.pressed ? HTextTone.secondary : HTextTone.brand,
            ),
            HSpace.hgap2,
            Expanded(
              child: HText(
                line,
                style: HTextStyle.bodySm,
                tone: HTextTone.brand,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
