import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeals_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// Today's nudge, as on the web home: "You can still appeal X until …",
/// the soonest deadline first, while a decision is still appealable in
/// time. Nothing otherwise. Reads [AppealsBloc]; opens Appeals.
class AppealReminderCard extends StatelessWidget {
  /// Creates the card.
  const AppealReminderCard({required this.onAppeals, super.key});

  /// Opens Appeals.
  final VoidCallback onAppeals;

  /// The decisions still appealable in time, soonest deadline first.
  static List<Appealable> inTime(AppealsState s) => switch (s) {
    AppealsReady(:final appeals) =>
      appeals.appealable.where((a) => a.inTime).toList()..sort(
        (a, b) => (a.filingDeadline ?? '').compareTo(b.filingDeadline ?? ''),
      ),
    _ => const [],
  };

  @override
  Widget build(BuildContext context) {
    final items = context.select<AppealsBloc, List<Appealable>>(
      (b) => inTime(b.state),
    );
    if (items.isEmpty) return const SizedBox.shrink();
    final t = Translations.of(context).student.appealReminder;
    final c = context.h.colors;
    final first = items.first;
    final until = isoDateLabel(first.filingDeadline, 'EEEE d MMMM');
    final more = items.length - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HSpace.gutter,
        HSpace.x4,
        HSpace.gutter,
        0,
      ),
      child: HPressable(
        onPressed: onAppeals,
        semanticsLabel: [
          t.title(date: until),
          first.label,
          if (more > 0) t.more(n: more),
          t.open,
        ].join('. '),
        excludeChildSemantics: true,
        builder: (context, _) => HCard(
          elevation: HCardElevation.flat,
          color: c.warningSoft,
          borderColor: c.warningSoft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HIcon(HIcons.review, tone: HTextTone.warning),
              HSpace.hgap3,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(t.title(date: until), style: HTextStyle.titleSm),
                    HText(first.label),
                    if (more > 0)
                      HText(
                        t.more(n: more),
                        style: HTextStyle.bodySm,
                        tone: HTextTone.secondary,
                      ),
                    HSpace.gap1,
                    HText(
                      t.open,
                      style: HTextStyle.labelMd,
                      tone: HTextTone.brand,
                    ),
                  ],
                ),
              ),
              HSpace.hgap2,
              const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
            ],
          ),
        ),
      ),
    );
  }
}
