import 'dart:async';

import 'package:flutter/services.dart'
    show
        LengthLimitingTextInputFormatter,
        TextCapitalization,
        TextInputAction,
        TextInputType;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/profile_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/profile_edit_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// "Edit your details" as a page sheet: names, mobile, emergency contact and
/// address, checked as the web checks them; the server's refusals show on
/// their fields. Closes with the saved details. Reads [ProfileEditCubit].
class ProfileEditPage extends StatelessWidget {
  /// Creates the page.
  const ProfileEditPage({required this.email, super.key});

  /// The login email (shown, not editable).
  final String email;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.profileEdit;
    final cubit = context.read<ProfileEditCubit>();
    final s = context.watch<ProfileEditCubit>().state;
    String? error(ProfileField f) =>
        s.serverErrors[f] ??
        switch (s.problems[f]) {
          ProfileProblem.required => t.required,
          ProfileProblem.phoneInvalid => t.phoneInvalid,
          ProfileProblem.phoneIncomplete => t.phoneIncomplete,
          null => null,
        };
    Widget field(
      ProfileField f,
      String label, {
      TextInputType? keyboard,
      int maxLines = 1,
      String? hint,
      bool required = false,
      TextCapitalization caps = TextCapitalization.words,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: HSpace.x4),
      child: HTextField(
        label: label,
        hint: hint,
        initialValue: s.draft[f],
        error: error(f),
        required: required,
        keyboardType: keyboard,
        textCapitalization: caps,
        textInputAction: maxLines > 1
            ? TextInputAction.newline
            : TextInputAction.next,
        maxLines: maxLines,
        minLines: maxLines > 1 ? 2 : null,
        inputFormatters: keyboard == TextInputType.phone
            ? [LengthLimitingTextInputFormatter(16)]
            : null,
        enabled: !s.saving,
        onChanged: (v) => cubit.changed(f, v),
      ),
    );
    final failure = s.failure;
    return BlocListener<ProfileEditCubit, ProfileEditState>(
      listenWhen: (a, b) => a.saved == null && b.saved != null,
      listener: (context, s) {
        unawaited(HHaptics.success());
        HToast.success(context, t.saved);
        Navigator.of(context).pop(s.saved);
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
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            HText(t.intro, tone: HTextTone.secondary),
            HSpace.gap4,
            field(ProfileField.firstName, t.firstName, required: true),
            field(ProfileField.lastName, t.lastName, required: true),
            field(ProfileField.fullName, t.fullName, required: true),
            HKeyValue(
              label: t.email,
              value: email,
              valueStyle: HTextStyle.bodyMd,
            ),
            HSpace.gap4,
            field(
              ProfileField.phone,
              t.phone,
              keyboard: TextInputType.phone,
              hint: t.phoneHint,
              required: true,
            ),
            field(
              ProfileField.emergencyContact,
              t.emergencyContact,
              keyboard: TextInputType.phone,
              hint: t.phoneHint,
            ),
            field(ProfileField.emergencyRelation, t.emergencyRelation),
            field(
              ProfileField.address,
              t.address,
              keyboard: TextInputType.streetAddress,
              maxLines: 3,
              caps: TextCapitalization.sentences,
            ),
            if (failure != null) ...[
              HText(serverText(failure, tr), tone: HTextTone.danger),
              HSpace.gap3,
            ],
          ],
        ),
        bottomBar: Padding(
          padding: const EdgeInsets.all(HSpace.gutter),
          child: HButton.filled(
            label: t.save,
            size: HButtonSize.lg,
            loading: s.saving,
            onPressed: s.saving ? null : () => unawaited(cubit.save()),
          ),
        ),
      ),
    );
  }
}
