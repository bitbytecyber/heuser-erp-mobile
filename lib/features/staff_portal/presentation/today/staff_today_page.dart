import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/board_bucket.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/today/staff_band.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/today/today_cards.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// The Staff portal's Today: the band (students in college now, or what
/// waits on the person), what waits on them, the registers so far, the
/// admissions office's day and the board by programme; each part only for
/// whoever may see it. Cache first, the skeleton is the real layout, read
/// again on resume. Reads `ReadCubit<StaffHome>`.
class StaffTodayPage extends StatefulWidget {
  /// Creates the page.
  const StaffTodayPage({
    required this.onBoard,
    required this.onApprovals,
    this.onFind,
    this.onAdmissions,
    super.key,
  });

  /// Opens the admissions office (`null` without it).
  final VoidCallback? onAdmissions;

  /// Opens the students in a bucket, of one group or all; resolves on close.
  final Future<void> Function(BoardBucket bucket, BoardTally? group) onBoard;

  /// Opens the Approvals tab.
  final VoidCallback onApprovals;

  /// Opens Find (`null` without it).
  final VoidCallback? onFind;

  @override
  State<StaffTodayPage> createState() => _StaffTodayPageState();
}

class _StaffTodayPageState extends State<StaffTodayPage> {
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onResume: () => unawaited(_refresh()),
  );

  @override
  void initState() {
    super.initState();
    _lifecycle; // ignore: unnecessary_statements, creates the listener
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _refresh() => context.read<ReadCubit<StaffHome>>().refresh();

  void _board(BoardBucket b, BoardTally? g) =>
      unawaited(widget.onBoard(b, g).then((_) => mounted ? _refresh() : null));

  static const _placeholder = StaffHome(
    date: '2026-01-05',
    campus: CampusRef(id: 0, name: 'Campus'),
    board: LiveBoard(
      asOf: '2026-01-05T10:00:00',
      totals: BoardTally(strength: 1400, inNow: 1200, out: 100, absent: 100),
      groups: [
        BoardTally(key: 'a', label: 'Programme', strength: 700, inNow: 600),
        BoardTally(key: 'b', label: 'Programme', strength: 700, inNow: 600),
      ],
    ),
    approvals: ApprovalCounts(kinds: ['leave'], counts: {'leave': 2}, total: 2),
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocConsumer<ReadCubit<StaffHome>, ReadState<StaffHome>>(
      listenWhen: (a, b) =>
          a is ReadReady<StaffHome> &&
          a.refreshing &&
          b is ReadReady<StaffHome> &&
          b.failure != null,
      listener: (context, _) =>
          HToast.error(context, t.staffPortal.today.refreshFailed),
      builder: (context, state) => ColoredBox(
        color: context.h.colors.surface,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            HSliverRefresh(
              onRefresh: _refresh,
              semanticsLabel: t.common.loading,
            ),
            ...switch (state) {
              ReadLoading() => [
                SliverToBoxAdapter(
                  child: HSkeleton(
                    enabled: true,
                    child: _body(context, _placeholder),
                  ),
                ),
              ],
              ReadFailed(:final failure) => [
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
                        title: t.staffPortal.today.loadFailed,
                        message: failureMessage(failure, t),
                        actionLabel: t.common.retry,
                        onAction: () => unawaited(_refresh()),
                      ),
                    ),
                  ),
                ),
              ],
              ReadReady(:final value) => [
                SliverToBoxAdapter(child: _body(context, value)),
              ],
            },
            SliverToBoxAdapter(
              child: SizedBox(
                height: MediaQuery.paddingOf(context).bottom + HSpace.x6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context, StaffHome home) {
    final board = home.board;
    final parts = <Widget>[
      if (home.approvals.kinds.isNotEmpty)
        WaitingCard(approvals: home.approvals, onOpen: widget.onApprovals),
      if (home.register case final r?) RegisterCard(register: r),
      if (home.admissions case final a?)
        AdmissionsCard(admissions: a, onOpen: widget.onAdmissions),
      if (board != null && board.groups.isNotEmpty)
        BoardGroupsCard(
          board: board,
          onGroup: (g) => _board(BoardBucket.absent, g),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StaffBand(
          home: home,
          onFind: widget.onFind,
          onBucket: (b) => _board(b, null),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.gutter,
            HSpace.x4,
            HSpace.gutter,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, p) in parts.indexed) ...[
                if (i > 0) HSpace.gap4,
                p,
              ],
            ],
          ),
        ),
      ],
    );
  }
}
