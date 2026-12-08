import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/change_form_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/change_form_fields.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// "New request" as a page sheet: the prescribed form (§21.1), what is
/// asked for, the subjects, and why. Closes with the request once sent.
/// Reads [ChangeFormCubit].
class ChangeFormPage extends StatelessWidget {
  /// Creates the page.
  const ChangeFormPage({required this.options, super.key});

  /// What can be asked for (from the Subject changes page).
  final ChangeOptions options;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.changes.form;
    final cubit = context.read<ChangeFormCubit>();
    final s = context.watch<ChangeFormCubit>().state;
    final error = s.incomplete
        ? t.incomplete
        : s.failure == null
        ? null
        : serverText(s.failure!, tr);
    return BlocListener<ChangeFormCubit, ChangeFormState>(
      listenWhen: (a, b) => a.sent == null && b.sent != null,
      listener: (context, s) {
        unawaited(HHaptics.success());
        Navigator.of(context).pop(s.sent);
      },
      child: HScaffold(
        appBar: HAppBar(
          title: t.title,
          showBack: false,
          leading: HIconButton(
            icon: HIcons.close,
            semanticsLabel: tr.common.cancel,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: ListView(
          padding: HSpace.page,
          children: [
            HText(t.consent, tone: HTextTone.secondary),
            HSpace.gap4,
            CategoryChoice(
              value: s.draft.category,
              onChanged: cubit.categoryChanged,
            ),
            ChangeSubjectFields(options: options, draft: s.draft, cubit: cubit),
            HSpace.gap4,
            HTextField(
              label: t.reason,
              maxLines: 5,
              minLines: 3,
              maxLength: 2000,
              onChanged: cubit.reasonChanged,
            ),
            if (error != null && error.isNotEmpty) ...[
              HSpace.gap3,
              HText(error, tone: HTextTone.danger),
            ],
          ],
        ),
        bottomBar: Padding(
          padding: const EdgeInsets.all(HSpace.gutter),
          child: HButton.filled(
            label: t.send,
            size: HButtonSize.lg,
            loading: s.sending,
            onPressed: s.sending ? null : () => unawaited(cubit.submit()),
          ),
        ),
      ),
    );
  }
}
