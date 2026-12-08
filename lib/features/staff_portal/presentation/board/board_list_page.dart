import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/board_bucket.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/today/staff_band.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';
import 'package:intl/intl.dart';

/// The students behind the board's figures, live: one bucket at a time
/// (in, left, late, not in, on leave), of one group or everyone; a row
/// opens the student when the person may look them up. Reads
/// `LookupCubit<BoardBucket, List<BoardStudent>>` (the route loads the
/// first bucket).
class BoardListPage extends StatefulWidget {
  /// Creates the page.
  const BoardListPage({
    required this.initial,
    this.group,
    this.tally,
    this.onStudent,
    super.key,
  });

  /// The bucket opened.
  final BoardBucket initial;

  /// The group (`null`: everyone).
  final BoardTally? group;

  /// The figures as Today read them, for the chips (`null`: no figures).
  final BoardTally? tally;

  /// Opens a student (`null` without Find).
  final ValueChanged<int>? onStudent;

  @override
  State<BoardListPage> createState() => _BoardListPageState();
}

class _BoardListPageState extends State<BoardListPage> {
  late BoardBucket _bucket = widget.initial;

  static const List<BoardBucket> _order = [
    BoardBucket.inNow,
    BoardBucket.out,
    BoardBucket.late,
    BoardBucket.absent,
    BoardBucket.leave,
  ];

  String _title(Translations$staffPortal$board$en b) => switch (_bucket) {
    BoardBucket.inNow => b.titleIn,
    BoardBucket.out => b.titleOut,
    BoardBucket.late => b.titleLate,
    BoardBucket.absent => b.titleAbsent,
    BoardBucket.leave => b.titleLeave,
  };

  void _pick(BoardBucket b) {
    if (b == _bucket) return;
    setState(() => _bucket = b);
    unawaited(
      context.read<LookupCubit<BoardBucket, List<BoardStudent>>>().load(b),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final b = t.staffPortal.board;
    final cubit = context.watch<LookupCubit<BoardBucket, List<BoardStudent>>>();
    final state = cubit.state;
    return HLargeTitleScaffold(
      title: widget.group?.label ?? b.everyone,
      onRefresh: () => cubit.load(_bucket),
      refreshLabel: t.common.loading,
      children: [
        // Chips, not a segmented control: five buckets with their figures
        // wrap at large text instead of running off the screen.
        Wrap(
          spacing: HSpace.x2,
          runSpacing: HSpace.x2,
          children: [
            for (final k in _order)
              HChip(
                [
                  bucketLabel(k, t),
                  if (widget.tally case final n?)
                    NumberFormat.decimalPattern().format(k.of(n)),
                ].join(' '),
                selected: k == _bucket,
                onTap: () => _pick(k),
              ),
          ],
        ),
        HSpace.gap4,
        ...switch (state) {
          null || ReadLoading() => [
            HSkeleton(
              enabled: true,
              child: Column(children: _rows(context, _placeholder)),
            ),
          ],
          ReadFailed(:final failure) => [
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.warning,
                tone: HTone.warning,
                title: b.loadFailed,
                message: failureMessage(failure, t),
                actionLabel: t.common.retry,
                onAction: () => cubit.load(_bucket),
              ),
            ),
          ],
          ReadReady(:final value) when value.isEmpty => [
            HText(_title(b), style: HTextStyle.labelLg),
            HSpace.gap2,
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.checkCircle,
                title: b.empty,
              ),
            ),
          ],
          ReadReady(:final value) => [
            HText(
              '${_title(b)} · ${b.count(n: value.length, total: NumberFormat.decimalPattern().format(value.length))}',
              style: HTextStyle.labelLg,
            ),
            HSpace.gap2,
            ..._rows(context, value),
          ],
        },
      ],
    );
  }

  static const _placeholder = [
    BoardStudent(id: 0, name: 'Student name', stdId: '2026000000'),
    BoardStudent(id: 1, name: 'Student name', stdId: '2026000000'),
    BoardStudent(id: 2, name: 'Student name', stdId: '2026000000'),
  ];

  /// One child per row (the page's list builds lazily), drawn as one
  /// grouped card: rounded at the ends, hairlines between.
  List<Widget> _rows(BuildContext context, List<BoardStudent> rows) {
    final b = Translations.of(context).staffPortal.board;
    final c = context.h.colors;
    String? when(BoardStudent s) {
      final at = DateTime.tryParse(s.at ?? '');
      if (at == null) return null;
      final time = DateFormat.jm().format(at.toLocal());
      return switch (_bucket) {
        BoardBucket.inNow => b.atIn(time: time),
        BoardBucket.out => b.atOut(time: time),
        _ => null,
      };
    }

    final open = widget.onStudent;
    const round = Radius.circular(HRadius.md);
    return [
      for (final (i, s) in rows.indexed)
        DecoratedBox(
          decoration: BoxDecoration(
            color: c.surfaceRaised,
            borderRadius: BorderRadius.vertical(
              top: i == 0 ? round : Radius.zero,
              bottom: i == rows.length - 1 ? round : Radius.zero,
            ),
            border: i == 0 ? null : Border(top: BorderSide(color: c.divider)),
          ),
          child: WorkRow(
            title: s.name,
            line: [
              s.stdId,
              if (widget.group == null) s.group,
            ].where((x) => x.isNotEmpty).join(' · '),
            detail: when(s),
            onTap: open == null ? null : () => open(s.id),
          ),
        ),
    ];
  }
}
