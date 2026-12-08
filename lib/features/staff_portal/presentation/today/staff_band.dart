import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/board_bucket.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';
import 'package:intl/intl.dart';

/// Today's scoreboard for office staff: the date and campus, then the one
/// big figure. With the live board it is the students in college now, of
/// the roll, the split bar and each bucket's figure (tap for who); without
/// it, the decisions waiting on the person.
class StaffBand extends StatelessWidget {
  /// Creates the band.
  const StaffBand({
    required this.home,
    required this.onBucket,
    this.onFind,
    super.key,
  });

  /// Today.
  final StaffHome home;

  /// Opens the students in a bucket.
  final ValueChanged<BoardBucket> onBucket;

  /// Opens Find (`null` without it).
  final VoidCallback? onFind;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal.today;
    final c = context.h.colors;
    final muted = c.onBrandFill.withValues(alpha: HOpacity.muted);
    final day = DateTime.tryParse(home.date) ?? DateTime.now();
    final board = home.board;
    return BrandBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: HText(
                  t.dateLine(
                    date: DateFormat('EEEE d MMM').format(day),
                    campus: home.campus.name,
                  ),
                  style: HTextStyle.titleSm,
                  color: muted,
                ),
              ),
              if (onFind != null)
                HPressable(
                  onPressed: onFind,
                  semanticsLabel: t.findStudent,
                  excludeChildSemantics: true,
                  builder: (context, _) => SizedBox.square(
                    dimension: HSpace.x10,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: HIcon(HIcons.search, color: c.onBrandFill),
                    ),
                  ),
                ),
            ],
          ),
          HSpace.gap2,
          if (board != null)
            ..._board(context, board)
          else if (home.approvals.total == 0)
            HText(
              t.nothingFigure,
              style: HTextStyle.headlineMd,
              color: c.onBrandFill,
            )
          else
            _figure(
              context,
              figure: '${home.approvals.total}',
              label: t.waitingFigure(n: home.approvals.total),
              semantics:
                  '${home.approvals.total} '
                  '${t.waitingFigure(n: home.approvals.total)}',
            ),
        ],
      ),
    );
  }

  List<Widget> _board(BuildContext context, LiveBoard board) {
    final t = Translations.of(context).staffPortal;
    final c = context.h.colors;
    final all = board.totals;
    final at = DateTime.tryParse(board.asOf);
    return [
      _figure(
        context,
        figure: NumberFormat.decimalPattern().format(all.inNow),
        label:
            '${t.today.inNow} '
            '${t.today.ofStudents(n: all.strength, total: _n(all.strength))}',
        semantics: t.today.figureLabel(n: all.strength, inNow: _n(all.inNow)),
      ),
      HSpace.gap3,
      HSplitBar(
        thick: true,
        total: all.strength,
        trackColor: c.onBrandFill.withValues(alpha: HOpacity.wash),
        semanticsLabel: t.today.figureLabel(
          n: all.strength,
          inNow: _n(all.inNow),
        ),
        parts: [
          HSplitPart.colored(value: all.inNow, color: c.onBrandFill),
          HSplitPart.colored(
            value: all.out,
            color: c.onBrandFill.withValues(alpha: HOpacity.half),
          ),
          HSplitPart.colored(
            value: all.leave,
            color: c.onBrandFill.withValues(alpha: HOpacity.soft),
          ),
        ],
      ),
      HSpace.gap3,
      Wrap(
        spacing: HSpace.x2,
        runSpacing: HSpace.x2,
        children: [
          for (final b in const [
            BoardBucket.out,
            BoardBucket.late,
            BoardBucket.absent,
            BoardBucket.leave,
          ])
            _BucketChip(
              figure: b.of(all),
              label: _bucketLabel(b, t.bucket),
              onTap: () => onBucket(b),
            ),
        ],
      ),
      if (at != null) ...[
        HSpace.gap2,
        HText(
          t.today.asOf(time: DateFormat.jm().format(at.toLocal())),
          style: HTextStyle.bodySm,
          color: c.onBrandFill.withValues(alpha: HOpacity.muted),
        ),
      ],
    ];
  }

  Widget _figure(
    BuildContext context, {
    required String figure,
    required String label,
    required String semantics,
  }) {
    final c = context.h.colors;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Semantics(
        label: semantics,
        excludeSemantics: true,
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: HSpace.x3,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: HText(
                figure,
                style: HTextStyle.displayXl,
                color: c.onBrandFill,
                tabular: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: HSpace.x3),
              child: HText(
                label,
                style: HTextStyle.titleMd,
                color: c.onBrandFill,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _n(int v) => NumberFormat.decimalPattern().format(v);

/// The words for a bucket.
String _bucketLabel(BoardBucket b, Translations$staffPortal$bucket$en t) =>
    switch (b) {
      BoardBucket.inNow => t.inNow,
      BoardBucket.out => t.out,
      BoardBucket.late => t.late,
      BoardBucket.absent => t.absent,
      BoardBucket.leave => t.leave,
    };

/// Public for the board list.
String bucketLabel(BoardBucket b, Translations t) =>
    _bucketLabel(b, t.staffPortal.bucket);

class _BucketChip extends StatelessWidget {
  const _BucketChip({
    required this.figure,
    required this.label,
    required this.onTap,
  });

  final int figure;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return HPressable(
      onPressed: onTap,
      semanticsLabel: '$figure $label',
      excludeChildSemantics: true,
      builder: (context, _) => DecoratedBox(
        decoration: BoxDecoration(
          color: c.onBrandFill.withValues(alpha: HOpacity.wash),
          borderRadius: HRadius.pillAll,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HSpace.x3,
            vertical: HSpace.x2,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              HText(
                NumberFormat.decimalPattern().format(figure),
                style: HTextStyle.titleSm,
                color: c.onBrandFill,
                tabular: true,
              ),
              HSpace.hgap1,
              HText(label, style: HTextStyle.bodySm, color: c.onBrandFill),
            ],
          ),
        ),
      ),
    );
  }
}
