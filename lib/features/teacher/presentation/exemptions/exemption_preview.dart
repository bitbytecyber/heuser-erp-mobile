import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_cubits.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// "Check": what the exemption would do before it is made (the server's
/// preview writes nothing): how many classes the students miss, who the
/// college will not pull out, and who has an assessment in the window,
/// which needs "Pull them out anyway".
class ExemptionPreviewCard extends StatelessWidget {
  /// Creates the card for [draft].
  const ExemptionPreviewCard({required this.draft, super.key});

  /// The draft.
  final ExemptionDraft draft;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.exemptions;
    final preview = context.watch<LookupCubit<ExemptionDraft, ExemptPreview>>();
    final form = context.read<ExemptionFormCubit>();
    final ready =
        draft.students.isNotEmpty &&
        draft.date != null &&
        draft.startsAt != null &&
        draft.endsAt != null;
    final s = preview.state;
    String names(List<ExemptClash> xs) =>
        {for (final x in xs) x.name}.join(', ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CappedText(
          child: HButton.outline(
            label: s is ReadLoading ? t.checking : t.check,
            icon: HIcons.calendar,
            loading: s is ReadLoading<ExemptPreview>,
            onPressed: ready ? () => preview.load(draft).ignore() : null,
          ),
        ),
        ...switch (s) {
          ReadReady(value: final p) => [
            HSpace.gap2,
            HText(t.preview(n: p.classes), style: HTextStyle.bodySm),
            if (p.blocked.isNotEmpty)
              HText(
                t.blocked(names: names(p.blocked)),
                style: HTextStyle.bodySm,
                tone: HTextTone.danger,
              ),
            if (p.clashes.isNotEmpty) ...[
              HText(
                t.clashes(names: names(p.clashes)),
                style: HTextStyle.bodySm,
                tone: HTextTone.danger,
              ),
              HCheckbox(
                value: draft.acknowledgeClashes,
                label: t.acknowledge,
                onChanged: (v) =>
                    form.edit((x) => x.copyWith(acknowledgeClashes: v)),
              ),
            ],
          ],
          ReadFailed(:final failure) => [
            HSpace.gap2,
            HText(
              failureMessage(failure, tr),
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          ],
          _ => const <Widget>[],
        },
      ],
    );
  }
}
