import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/change_rows.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/changes_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';

/// Subject changes (SOP Part B): the window, "Make a request" while it is
/// open and nothing else is in progress, and the student's requests with
/// where each stands; withdraw one in progress, appeal a refusal. Reads
/// [ChangesBloc]; [onNew] opens the form and resolves with the request.
class ChangesPage extends StatelessWidget {
  /// Creates the page.
  const ChangesPage({required this.onNew, super.key});

  /// Opens the new-request form with the options; the request once sent,
  /// else `null`.
  final Future<ChangeRequestRow?> Function(ChangeOptions options) onNew;

  static const _placeholder = SubjectChanges(
    options: ChangeOptions(enrolled: true, phase: 'open', openRequest: 0),
    requests: [
      ChangeRequestRow(
        id: 0,
        what: 'Subject: change teacher from one section to another',
        studentStatus: 'With Academics',
        submittedAt: '2026-01-01T10:00:00Z',
        reason: 'The reason as the student wrote it.',
        stage: 'gate2',
      ),
    ],
  );

  Future<void> _new(BuildContext context, ChangeOptions options) async {
    final t = Translations.of(context).student.changes;
    final bloc = context.read<ChangesBloc>();
    final sent = await onNew(options);
    if (sent == null || !context.mounted) return;
    HToast.success(context, t.sentToast);
    bloc.add(const ChangesEvent.refreshed());
  }

  Future<void> _withdraw(BuildContext context, ChangeRequestRow r) async {
    final tr = Translations.of(context);
    final bloc = context.read<ChangesBloc>();
    final yes = await HActionSheet.show<bool>(
      context,
      title: tr.student.changes.withdrawTitle,
      message: tr.student.changes.withdrawBody,
      cancelLabel: tr.common.cancel,
      actions: [
        HSheetAction(
          label: tr.student.changes.withdraw,
          value: true,
          destructive: true,
        ),
      ],
    );
    if (yes ?? false) bloc.add(ChangesEvent.withdrawRequested(r.id));
  }

  Future<void> _appeal(BuildContext context, ChangeRequestRow r) async {
    final t = Translations.of(context).student.changes;
    final bloc = context.read<ChangesBloc>();
    final text = await TextPromptSheet.show(
      context,
      title: t.appealTitle,
      label: t.appealLabel,
      hint: t.appealHint,
      send: t.appeal,
      requiredMessage: t.appealRequired,
      maxLength: 4000,
    );
    if (text != null) bloc.add(ChangesEvent.appealRequested(r.id, text));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<ChangesBloc>();
    return BlocListener<ChangesBloc, ChangesState>(
      listenWhen: (a, b) =>
          b is ChangesReady &&
          b.notice != null &&
          (a is! ChangesReady || a.noticeSeq != b.noticeSeq),
      listener: (context, s) => switch ((s as ChangesReady).notice!) {
        ChangesNoticeWithdrawn() => HToast.success(
          context,
          t.student.changes.withdrawnToast,
        ),
        ChangesNoticeAppealed() => HToast.success(
          context,
          t.student.changes.appealSent,
        ),
        ChangesNoticeFailed(:final failure) => HToast.error(
          context,
          serverText(failure, t),
        ),
      },
      child: BlocBuilder<ChangesBloc, ChangesState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.student.changes.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const ChangesEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! ChangesReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            ChangesLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            ChangesFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.student.changes.loadFailedTitle,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => bloc.add(const ChangesEvent.refreshed()),
                ),
              ),
            ],
            ChangesRestricted(:final restriction) => [
              RestrictionView(restriction: restriction),
            ],
            ChangesReady(:final changes, :final busyId) => [
              _body(context, changes, busyId: busyId),
            ],
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, SubjectChanges c, {int? busyId}) {
    final tr = Translations.of(context);
    final t = tr.student.changes;
    final o = c.options;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(t.intro, style: HTextStyle.bodySm, tone: HTextTone.secondary),
        HSpace.gap4,
        HCard(
          elevation: HCardElevation.flat,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HIcon(HIcons.calendar, tone: HTextTone.secondary),
              HSpace.hgap3,
              Expanded(child: HText(windowNote(o, tr))),
            ],
          ),
        ),
        if (canRequestChange(o)) ...[
          HSpace.gap3,
          HButton.filled(
            label: t.newRequest,
            icon: HIcons.add,
            onPressed: () => unawaited(_new(context, o)),
          ),
        ] else if (o.openRequest != null && o.phase == 'open') ...[
          HSpace.gap3,
          HText(
            t.openRequest,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
        ],
        HSpace.gap4,
        SectionCard(
          title: t.yoursTitle,
          empty: t.noRequests,
          rows: [
            for (final r in c.requests)
              ChangeRowView(
                row: r,
                busy: busyId == r.id,
                onWithdraw: () => unawaited(_withdraw(context, r)),
                onAppeal: () => unawaited(_appeal(context, r)),
              ),
          ],
        ),
      ],
    );
  }
}
