import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/forms/discard_guard.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// A form page sheet over a [DraftFormCubit]: the large title with a close
/// control, the [fields], the server's refusal under them, and the send
/// button pinned at the bottom. Closes with what was made.
class FormSheet<D, R> extends StatelessWidget {
  /// Creates the sheet.
  const FormSheet({
    required this.cubit,
    required this.title,
    required this.submitLabel,
    required this.doneMessage,
    required this.fields,
    this.confirm,
    this.lead,
    super.key,
  });

  /// Asked once the draft is valid, before it is sent (a freeze says what
  /// the student will see); `false` keeps the sheet open, nothing sent.
  final Future<bool> Function(BuildContext context, D draft)? confirm;

  /// Above the fields (what the form is about).
  final Widget? lead;

  /// The form's cubit (a subclass adds what its fields need).
  final DraftFormCubit<D, R> cubit;

  /// The large title.
  final String title;

  /// The send button.
  final String submitLabel;

  /// Toasted when the server took it.
  final String doneMessage;

  /// The fields for a state.
  final List<Widget> Function(BuildContext context, DraftFormState<D, R> s)
  fields;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    return BlocConsumer<DraftFormCubit<D, R>, DraftFormState<D, R>>(
      bloc: cubit,
      listenWhen: (a, b) =>
          (a.done == null && b.done != null) ||
          (a.failure == null && b.failure != null),
      listener: (context, s) {
        if (s.done != null) {
          unawaited(HHaptics.success());
          HToast.success(context, doneMessage);
          Navigator.of(context).pop(s.done);
        } else if (s.failure case final f?) {
          // Also under the fields; the toast is what a teacher at the
          // bottom of a long form sees.
          unawaited(HHaptics.error());
          HToast.error(context, failureMessage(f, Translations.of(context)));
        }
      },
      builder: (context, s) => DiscardGuard(
        dirty: s.done == null && s.draft != cubit.initial,
        child: HLargeTitleScaffold(
          title: title,
          showBack: false,
          actions: [
            HIconButton(
              icon: HIcons.close,
              semanticsLabel: tr.common.close,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ],
          bottomBar: Padding(
            padding: const EdgeInsets.all(HSpace.gutter),
            child: CappedText(
              child: HButton.filled(
                label: submitLabel,
                loading: s.sending,
                onPressed: s.sending ? null : () => unawaited(_send(context)),
              ),
            ),
          ),
          children: [
            if (lead != null) ...[lead!, HSpace.gap4],
            ...fields(context, s),
            if (s.failure case final f?) ...[
              HSpace.gap3,
              HText(
                failureMessage(f, tr),
                style: HTextStyle.bodySm,
                tone: HTextTone.danger,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _send(BuildContext context) async {
    final ask = confirm;
    if (ask != null && cubit.isValid(cubit.state.draft)) {
      if (!await ask(context, cubit.state.draft)) return;
    }
    await cubit.submit();
  }
}
