import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_band.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_bloc.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_footer.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_list.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_skeleton.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_times_card.dart';
import 'package:intl/intl.dart';

/// A class's register, built for a classroom: the band with the count, the
/// rule in force, the students the caller can mark (each a row of 48-high
/// marks) and those who are not in class, then the class times; "Everyone
/// else present" and Send pinned within reach of a thumb. Leaving with marks
/// not sent asks first. Reads [RegisterBloc].
class RegisterPage extends StatelessWidget {
  /// Creates the page.
  const RegisterPage({this.clock = DateTime.now, super.key});

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocConsumer<RegisterBloc, RegisterState>(
      listenWhen: (a, b) =>
          (b.refreshFailure != null && a.refreshFailure == null) ||
          (a.send != b.send &&
              (b.send == SendStatus.sent || b.send == SendStatus.failed)),
      listener: (context, s) {
        if (s.send == SendStatus.sent) unawaited(HHaptics.success());
        if (s.send == SendStatus.failed) unawaited(HHaptics.error());
        if (s.refreshFailure != null && s.register != null) {
          HToast.error(context, t.teacher.refreshFailed);
        }
      },
      builder: (context, state) {
        final r = state.register;
        final readOnly = r == null ? null : whyReadOnly(r, clock());
        final timesOk = r == null || _timesOk(r, state);
        return PopScope(
          canPop: !state.dirty || state.send == SendStatus.queued,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) unawaited(_confirmLeave(context, state));
          },
          child: HScaffold(
            // The band runs under the status bar.
            safeAreaBody: false,
            bottomBar: r == null || readOnly != null
                ? null
                : RegisterFooter(state: state, timesOk: timesOk),
            body: ColoredBox(
              color: context.h.colors.surface,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  HSliverRefresh(
                    onRefresh: () async => context.read<RegisterBloc>().add(
                      const RegisterEvent.refreshed(),
                    ),
                    semanticsLabel: t.common.loading,
                  ),
                  ..._content(context, state, readOnly, t),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: MediaQuery.paddingOf(context).bottom + HSpace.x6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  bool _timesOk(SessionRegister r, RegisterState s) {
    final w = timeWindow(r.session.startsAt, r.session.endsAt);
    final at = clock();
    final now = r.date == isoDay(at) ? at.hour * 60 + at.minute : null;
    final start = s.doorClosed ?? minutesOf(r.session.actualStart);
    return doorClosedProblem(s.doorClosed, w, now: now) == null &&
        classEndedProblem(s.classEnded, w, start: start, now: now) == null;
  }

  Future<void> _confirmLeave(BuildContext context, RegisterState s) async {
    final t = Translations.of(context).teacher.register;
    final bloc = context.read<RegisterBloc>();
    final nav = Navigator.of(context);
    final choice = await HActionSheet.show<bool>(
      context,
      title: t.leaveTitle,
      message: t.leaveMessage(n: s.changes.length),
      cancelLabel: Translations.of(context).common.cancel,
      actions: [
        HSheetAction(label: t.leaveSend, value: true),
        HSheetAction(label: t.leaveDiscard, value: false, destructive: true),
      ],
    );
    if (choice == null) return;
    // Sending first: the outbox keeps the marks even if the page closes
    // before the server answers.
    if (choice) {
      bloc.add(const RegisterEvent.saved());
      final after = await bloc.stream.firstWhere(
        (x) => switch (x.send) {
          SendStatus.sent || SendStatus.queued || SendStatus.failed => true,
          _ => false,
        },
      );
      // Refused: stay, so the marks can be fixed.
      if (after.send == SendStatus.failed) return;
    }
    nav.pop();
  }

  List<Widget> _content(
    BuildContext context,
    RegisterState state,
    ReadOnlyReason? readOnly,
    Translations t,
  ) {
    final r = state.register;
    if (r == null) {
      if (state.loadFailure case final f?) {
        return [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              HSpace.gutter,
              MediaQuery.paddingOf(context).top + HSpace.x8,
              HSpace.gutter,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.teacher.register.loadFailed,
                  message: failureMessage(f, t),
                  actionLabel: t.common.retry,
                  onAction: () => context.read<RegisterBloc>().add(
                    const RegisterEvent.refreshed(),
                  ),
                ),
              ),
            ),
          ),
        ];
      }
      return const [SliverToBoxAdapter(child: RegisterSkeleton())];
    }
    final bloc = context.read<RegisterBloc>();
    return [
      SliverToBoxAdapter(
        child: RegisterBand(
          register: r,
          tally: tallyOf(r, state.draft),
          backLabel: t.common.back,
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          HSpace.gutter,
          HSpace.x4,
          HSpace.gutter,
          0,
        ),
        sliver: SliverToBoxAdapter(child: _Rule(r, readOnly)),
      ),
      ...registerList(
        register: r,
        draft: state.draft,
        onMark: readOnly == null
            ? (id, m) => bloc.add(RegisterEvent.marked(id, m))
            : null,
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          HSpace.gutter,
          HSpace.x4,
          HSpace.gutter,
          0,
        ),
        sliver: SliverToBoxAdapter(
          child: RegisterTimesCard(
            register: r,
            doorClosed: state.doorClosed,
            classEnded: state.classEnded,
            enabled: readOnly == null,
            clock: clock,
          ),
        ),
      ),
    ];
  }
}

/// The rule in force, or why the register reads only.
class _Rule extends StatelessWidget {
  const _Rule(this.r, this.readOnly);
  final SessionRegister r;
  final ReadOnlyReason? readOnly;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.register;
    final day = DateTime.tryParse(r.date);
    final text = switch (readOnly) {
      ReadOnlyReason.dayClosed => t.readOnlyClosed,
      ReadOnlyReason.notYours => t.readOnlyNotYours,
      ReadOnlyReason.cancelled => t.readOnlyCancelled,
      ReadOnlyReason.future => t.readOnlyFuture(
        day: day == null ? r.date : DateFormat('EEEE d MMM').format(day),
      ),
      null => r.gateFirst ? t.gateFirst : t.gateOff,
    };
    return HCard(
      elevation: HCardElevation.flat,
      color: readOnly == null ? null : context.h.colors.infoSoft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HIcon(
            readOnly == null ? HIcons.info : HIcons.lock,
            tone: HTextTone.info,
          ),
          HSpace.hgap3,
          Expanded(
            child: HText(
              text,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
