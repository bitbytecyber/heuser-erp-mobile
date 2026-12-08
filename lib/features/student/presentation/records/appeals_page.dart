import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeal_rows.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeals_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';

/// Appeals (§49.2): what the student may still appeal, with the deadline
/// and to whom, and their appeals with the outcome. Open while suspended.
/// Reads [AppealsBloc].
class AppealsPage extends StatelessWidget {
  /// Creates the page.
  const AppealsPage({this.onOverview, super.key});

  /// Opens the overview (offered under a Restriction).
  final VoidCallback? onOverview;

  static const _placeholder = StudentAppeals(
    appealable: [
      Appealable(
        kind: 'flag',
        id: 0,
        label: 'Formal flag in Subject: below 85%, raised 1 Jan',
        filingDeadline: '2026-01-05',
        authorityLabel: 'Dean',
      ),
    ],
    appeals: [
      AppealRow(
        id: 0,
        consequence: 'Probation in Subject from 1 Jan 2026',
        authorityLabel: 'Dean',
        filedAt: '2026-01-02',
        grounds: 'The grounds of the appeal as the student wrote them.',
        status: AppealStatus.open,
        decisionDue: '2026-01-09',
      ),
    ],
  );

  Future<void> _appeal(BuildContext context, Appealable item) async {
    final t = Translations.of(context).student.appeals;
    final bloc = context.read<AppealsBloc>();
    final grounds = await TextPromptSheet.show(
      context,
      title: t.sheetTitle,
      label: t.sheetLabel,
      hint: t.sheetHint,
      send: t.send,
      requiredMessage: t.groundsRequired,
      maxLength: 4000,
    );
    if (grounds != null) bloc.add(AppealsEvent.fileRequested(item, grounds));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<AppealsBloc>();
    return BlocListener<AppealsBloc, AppealsState>(
      listenWhen: (a, b) =>
          b is AppealsReady &&
          b.notice != null &&
          (a is! AppealsReady || a.noticeSeq != b.noticeSeq),
      listener: (context, s) => switch ((s as AppealsReady).notice!) {
        AppealsNoticeFiled(:final appeal) => HToast.success(
          context,
          appeal.status == AppealStatus.outOfTime
              ? t.student.appeals.recordedLate
              : t.student.appeals.filedToast(
                  authority: appeal.authorityLabel,
                  date: isoDateLabel(appeal.decisionDue, 'd MMM'),
                ),
        ),
        AppealsNoticeFailed(:final failure) => HToast.error(
          context,
          serverText(failure, t),
        ),
      },
      child: BlocBuilder<AppealsBloc, AppealsState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.student.appeals.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const AppealsEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! AppealsReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            AppealsLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            AppealsFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.student.appeals.loadFailedTitle,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => bloc.add(const AppealsEvent.refreshed()),
                ),
              ),
            ],
            AppealsRestricted(:final restriction) => [
              RestrictionView(restriction: restriction, onOverview: onOverview),
            ],
            AppealsReady(:final appeals, :final busyKey) => [
              _body(context, appeals, busyKey: busyKey),
            ],
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, StudentAppeals a, {String? busyKey}) {
    final t = Translations.of(context).student.appeals;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(t.intro, style: HTextStyle.bodySm, tone: HTextTone.secondary),
        HSpace.gap4,
        SectionCard(
          title: t.canAppealTitle,
          empty: t.nothingToAppeal,
          rows: [
            for (final x in a.appealable)
              AppealableRow(
                item: x,
                busy: busyKey == AppealsBloc.keyOf(x),
                onAppeal: () => unawaited(_appeal(context, x)),
              ),
          ],
        ),
        HSpace.gap4,
        SectionCard(
          title: t.yoursTitle,
          empty: t.noAppeals,
          rows: [for (final x in a.appeals) AppealView(appeal: x)],
        ),
        HSpace.gap3,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HIcon(
              HIcons.info,
              size: HIconSize.sm,
              tone: HTextTone.secondary,
            ),
            HSpace.hgap2,
            Expanded(
              child: HText(
                t.markNote,
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
