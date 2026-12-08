import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_rules.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/decide_cubit.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/decide_effects.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/decide_facts.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/decide_words.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// The decision on one approval, a page sheet: who and what, what deciding
/// either way does, the note, and the two answers. HR leave that would take
/// a balance below zero comes back with the server's warning and "Approve
/// anyway". Closes with `true` once decided. Reads [DecideCubit] (and, for
/// a tutor application, `ReadCubit<TutorFacts>` beside it).
class DecideSheet extends StatelessWidget {
  /// Creates the sheet.
  const DecideSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final d = t.staffPortal.decide;
    final cubit = context.read<DecideCubit>();
    final item = cubit.item;
    return BlocConsumer<DecideCubit, DecideState>(
      listenWhen: (a, b) =>
          (a.done == null && b.done != null) ||
          (a.failure == null && b.failure != null) ||
          // A decision sent without its required words: the field's error
          // may be off screen, so say it where the buttons are too.
          (!b.sending &&
              b.checked &&
              (!a.checked || a.tried != b.tried) &&
              cubit.missingNote(b)),
      listener: (context, s) {
        if (s.done case final approved?) {
          unawaited(HHaptics.success());
          HToast.success(context, d.done(item.kind, approved: approved));
          Navigator.of(context).pop(true);
        } else if (s.failure case final f?) {
          unawaited(HHaptics.error());
          HToast.error(context, failureMessage(f, t));
        } else if (cubit.missingNote(s)) {
          unawaited(HHaptics.error());
          HToast.error(context, d.noteMissing(item.kind));
        }
      },
      builder: (context, s) => HLargeTitleScaffold(
        title: d.title(item.kind),
        showBack: false,
        actions: [
          HIconButton(
            icon: HIcons.close,
            semanticsLabel: t.common.close,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ],
        bottomBar: canDecide(item) ? _Answers(state: s, item: item) : null,
        children: [
          DecideFacts(item: item),
          HSpace.gap4,
          DecideEffects(item: item),
          if (canDecide(item)) ...[
            HSpace.gap4,
            HTextField(
              label: d.noteLabel(item),
              helper: d.noteHelper(item),
              error: s.checked && cubit.missingNote(s)
                  ? d.noteMissing(item.kind)
                  : null,
              // Required whichever the answer (a CRP appeal); holding an
              // offer asks for it when Hold is pressed.
              required: noteRequired(item.kind, approve: true),
              minLines: 2,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              onChanged: cubit.note,
            ),
          ],
          if (s.short case final warning?) ...[
            HSpace.gap4,
            HCard(
              elevation: HCardElevation.flat,
              color: context.h.colors.warningSoft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(d.shortTitle, style: HTextStyle.titleSm),
                  if (warning.isNotEmpty)
                    HText(warning, style: HTextStyle.bodySm),
                ],
              ),
            ),
          ],
          if (s.failure case final f?) ...[
            HSpace.gap3,
            HText(
              failureMessage(f, t),
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          ],
        ],
      ),
    );
  }
}

/// The two answers, or "Approve anyway" / "Not now" after a short-balance
/// warning. Stacked so neither truncates at large text.
class _Answers extends StatelessWidget {
  const _Answers({required this.state, required this.item});

  final DecideState state;
  final ApprovalItem item;

  @override
  Widget build(BuildContext context) {
    final d = Translations.of(context).staffPortal.decide;
    final cubit = context.read<DecideCubit>();
    final busy = state.sending;
    final short = state.short != null;
    return Padding(
      padding: const EdgeInsets.all(HSpace.gutter),
      child: CappedText(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HButton.filled(
              label: short ? d.approveAnyway : d.yes(item.kind),
              loading: busy,
              onPressed: busy
                  ? null
                  : () => unawaited(cubit.decide(approve: true, force: short)),
            ),
            if (short || canDecline(item)) ...[
              HSpace.gap2,
              HButton.outline(
                label: short ? d.keepPending : d.no(item.kind),
                onPressed: busy
                    ? null
                    : short
                    ? cubit.keepPending
                    : () => unawaited(cubit.decide(approve: false)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
