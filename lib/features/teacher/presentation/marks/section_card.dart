import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sheet_labels.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_bloc.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// One of the caller's sections on the sheet: where its marks sheet stands
/// (with the Head of Academics' reason when returned) and, while it is
/// open, "Send … to the Head of Academics" once every student has a mark.
class SheetSectionCard extends StatelessWidget {
  /// Creates the card.
  const SheetSectionCard({
    required this.section,
    required this.state,
    super.key,
  });

  /// The section.
  final SittingSection section;

  /// The sheet's state.
  final SittingState state;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.marks;
    final s = state.sitting!;
    final g = section;
    final name = classLabel(g.name);
    final sheet = g.sheet;
    final left = leftIn(s, g.id);
    final open = openSections(s).contains(g.id);
    final pill = sheetPill(context, sheet?.status);
    final note = switch (sheet?.status) {
      'submitted' => t.locked(section: name),
      'approved' => t.approvedNote(section: name),
      'returned' => t.returnedNote(
        who: sheet!.decidedBy ?? '',
        reason: sheet.reason,
      ),
      _ when left > 0 => t.submitLeft(n: left, section: name),
      _ => null,
    };
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: HText(name, style: HTextStyle.titleSm)),
              HStatusPill(pill.label, tone: pill.tone),
            ],
          ),
          if (note != null) ...[
            HSpace.gap2,
            HText(note, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          ],
          if (open) ...[
            HSpace.gap3,
            CappedText(
              child: HButton.tonal(
                label: state.dirty ? t.submitUnsent : t.submit,
                icon: HIcons.send,
                loading: state.submitting == g.id,
                onPressed:
                    canSubmit(s, g.id) &&
                        !state.dirty &&
                        state.submitting == null
                    ? () => context.read<SittingBloc>().add(
                        SittingEvent.sectionSubmitted(g.id),
                      )
                    : null,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
