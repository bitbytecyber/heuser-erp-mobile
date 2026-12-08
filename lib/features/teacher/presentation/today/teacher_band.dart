import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/today_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/day_strip.dart';
import 'package:intl/intl.dart';

/// Today's scoreboard for a teacher: the date and campus, the one big
/// figure (classes still to teach today, of how many) and the shared now /
/// next strip, which moves on by itself as classes start and end.
class TeacherBand extends StatelessWidget {
  /// Creates the band.
  const TeacherBand({
    required this.home,
    required this.onFindStudent,
    this.clock = DateTime.now,
    super.key,
  });

  /// Today.
  final TeacherHome home;

  /// Opens the student search.
  final VoidCallback onFindStudent;

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.today;
    final c = context.h.colors;
    final muted = c.onBrandFill.withValues(alpha: HOpacity.muted);
    final now = clock();
    final today = classesToday(home);
    final held = classesHeld(today);
    final left = classesLeft(today, now.hour * 60 + now.minute);
    // Once every class is over the figure counts what was taught, not a zero.
    final done = left == 0;
    final day = DateTime.tryParse(home.day) ?? now;
    final next = nextClassAfterToday(home);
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
                    campus: home.context.campusName,
                  ),
                  style: HTextStyle.titleSm,
                  color: muted,
                ),
              ),
              HPressable(
                onPressed: onFindStudent,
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
          if (held == 0)
            HText(
              t.noClassesToday,
              style: HTextStyle.headlineMd,
              color: c.onBrandFill,
            )
          else
            MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              child: Semantics(
                label: done
                    ? t.doneLabel(n: held)
                    : t.figureLabel(n: held, left: left),
                excludeSemantics: true,
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.end,
                  spacing: HSpace.x3,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: HText(
                        '${done ? held : left}',
                        style: HTextStyle.displayXl,
                        color: c.onBrandFill,
                        tabular: true,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: HSpace.x3),
                      child: HText(
                        done ? t.classesDone(n: held) : t.classesLeft(n: held),
                        style: HTextStyle.titleMd,
                        color: c.onBrandFill,
                        tabular: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          HSpace.gap3,
          DayStrip(
            classes: [for (final k in today) todayClassOf(k)],
            nextClass: next == null ? null : todayClassOf(next),
            clock: clock,
          ),
        ],
      ),
    );
  }
}
