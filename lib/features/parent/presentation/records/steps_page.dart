import 'package:flutter/widgets.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_step.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/today/steps_card.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';

/// Every parent-level step this year, newest first. Reads
/// `ReadCubit<WardSteps>`.
class StepsPage extends StatelessWidget {
  /// Creates the page.
  const StepsPage({super.key});

  static const _placeholder = WardSteps(
    steps: [
      WardStep(
        on: '2026-01-01',
        kindLabel: 'Bunk',
        subject: 'Subject',
        action: 'What the college did, in the SOP words.',
      ),
      WardStep(
        on: '2026-01-01',
        kindLabel: 'Below 95%',
        subject: 'Subject',
        action: 'What the college did.',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    return WardReadPage<WardSteps>(
      title: t.stepsTitle,
      failedTitle: t.stepsFailed,
      placeholder: _placeholder,
      builder: (context, s) => [StepsTimeline(steps: s.steps)],
    );
  }
}
