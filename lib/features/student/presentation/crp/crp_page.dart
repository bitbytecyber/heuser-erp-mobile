import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/crp/crp_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/crp/crp_join_sheet.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/crp_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/crp/crp_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';

/// Career Readiness: the student's places first (CRP % apart from class
/// attendance), then CRPs open for sign-up, those that suit their
/// subjects first. Reads [CrpBloc]; [repo] drives the join sheet.
class CrpPage extends StatelessWidget {
  /// Creates the page.
  const CrpPage({required this.repo, this.clock, super.key});

  /// For the join sheet's check and join.
  final CrpRepository repo;

  /// Today, for appeal deadlines (tests).
  final DateTime Function()? clock;

  static const _placeholder = StudentCrp(
    mine: [CrpPlace(id: 0, crpName: 'Programme name', groupName: 'Group 1')],
    open: [
      CrpOffer(
        id: 0,
        name: 'Programme name',
        description: 'What the programme covers',
        groups: [CrpGroupRow(id: 0, name: 'Group 1')],
      ),
    ],
  );

  Future<void> _join(BuildContext context, CrpOffer crp, CrpGroupRow g) async {
    final t = Translations.of(context).student.crp;
    final bloc = context.read<CrpBloc>();
    final place = await CrpJoinSheet.show(
      context,
      repo: repo,
      crp: crp,
      group: g,
    );
    if (place == null || !context.mounted) return;
    HToast.success(context, t.joinedToast(crp: place.crpName));
    bloc.add(const CrpEvent.refreshed());
  }

  Future<void> _leave(BuildContext context, CrpPlace p) async {
    final tr = Translations.of(context);
    final bloc = context.read<CrpBloc>();
    final yes = await HActionSheet.show<bool>(
      context,
      title: tr.student.crp.leaveTitle(crp: p.crpName),
      message: tr.student.crp.leaveBody,
      cancelLabel: tr.common.cancel,
      actions: [
        HSheetAction(
          label: tr.student.crp.leave,
          value: true,
          icon: HIcons.logout,
          destructive: true,
        ),
      ],
    );
    if (yes ?? false) bloc.add(CrpEvent.leaveRequested(p.id));
  }

  Future<void> _appeal(BuildContext context, CrpPlace p) async {
    final t = Translations.of(context).student.crp;
    final bloc = context.read<CrpBloc>();
    final grounds = await TextPromptSheet.show(
      context,
      title: t.appealTitle,
      label: t.appealLabel,
      hint: t.appealHint,
      send: t.appealSend,
      requiredMessage: t.appealRequired,
      maxLength: 2000,
    );
    if (grounds != null) {
      bloc.add(CrpEvent.appealRequested(p.withdrawal!.id, grounds));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<CrpBloc>();
    return BlocListener<CrpBloc, CrpState>(
      listenWhen: (a, b) =>
          b is CrpReady &&
          b.notice != null &&
          (a is! CrpReady || a.noticeSeq != b.noticeSeq),
      listener: (context, s) => switch ((s as CrpReady).notice!) {
        CrpNoticeLeft(:final crp) => HToast.success(
          context,
          t.student.crp.leftToast(crp: crp),
        ),
        CrpNoticeAppealed() => HToast.success(
          context,
          t.student.crp.appealSent,
        ),
        CrpNoticeFailed(:final failure) => HToast.error(
          context,
          serverText(failure, t),
        ),
      },
      child: BlocBuilder<CrpBloc, CrpState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.student.crp.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const CrpEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! CrpReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            CrpLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            CrpFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.student.crp.loadFailedTitle,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => bloc.add(const CrpEvent.refreshed()),
                ),
              ),
            ],
            CrpRestricted(:final restriction) => [
              RestrictionView(restriction: restriction),
            ],
            CrpReady(:final crp, :final busyKey) => [
              _body(context, crp, busyKey: busyKey),
            ],
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, StudentCrp crp, {String? busyKey}) {
    final t = Translations.of(context).student.crp;
    final today = (clock ?? DateTime.now)();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          title: t.myPlaces,
          empty: t.noPlaces,
          lead: crp.mine.isEmpty
              ? null
              : HText(
                  t.apart,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
          rows: [
            for (final p in placesInOrder(crp.mine, today))
              PlaceRow(
                place: p,
                today: today,
                busyKey: busyKey,
                onLeave: () => unawaited(_leave(context, p)),
                onAppeal: () => unawaited(_appeal(context, p)),
              ),
          ],
        ),
        HSpace.gap4,
        HText(t.open, style: HTextStyle.titleMd),
        HSpace.gap2,
        if (crp.open.isEmpty)
          HText(t.noOpen, tone: HTextTone.secondary)
        else
          for (final c in crp.open) ...[
            CrpOfferCard(
              crp: c,
              onGroup: (g) => unawaited(_join(context, c, g)),
            ),
            HSpace.gap3,
          ],
      ],
    );
  }
}
