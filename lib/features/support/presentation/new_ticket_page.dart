import 'dart:async';

import 'package:flutter/services.dart' show TextInputAction, TextInputType;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/support/domain/ticket_rules.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_failure.dart';
import 'package:heuser_erp_mobile/features/support/presentation/new_ticket_cubit.dart';

/// "Ask for help", a page sheet: subject, the question, and how to reach
/// the student (phone required, prefilled; email optional). Pops with the
/// ticket raised. Reads [NewTicketCubit].
class NewTicketPage extends StatelessWidget {
  /// Creates the page.
  const NewTicketPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.helpdesk;
    final cubit = context.read<NewTicketCubit>();
    final s = context.watch<NewTicketCubit>().state;
    String? error(String field) => switch (s.problems[field]) {
      TicketProblem.required => h.required,
      TicketProblem.tooLong => h.tooLong,
      null => fieldError(s.failure, field),
    };
    final f = s.failure;
    final general = f == null || (f is Validation && f.fieldErrors.isNotEmpty)
        ? null
        : helpdeskFailureText(f, t);
    return BlocListener<NewTicketCubit, NewTicketState>(
      listenWhen: (a, b) => a.sent == null && b.sent != null,
      listener: (context, s) {
        HHaptics.success().ignore();
        Navigator.of(context).pop(s.sent);
      },
      child: HScaffold(
        appBar: HAppBar(
          title: h.formTitle,
          showBack: false,
          leading: HIconButton(
            icon: HIcons.close,
            semanticsLabel: t.common.cancel,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: ListView(
          padding: HSpace.page,
          children: [
            HText(h.formNote, tone: HTextTone.secondary),
            HSpace.gap4,
            HTextField(
              label: h.subject,
              hint: h.subjectHint,
              required: true,
              maxLength: ticketSubjectMax,
              textInputAction: TextInputAction.next,
              error: error('subject'),
              onChanged: (v) => cubit.changed((d) => d.copyWith(subject: v)),
            ),
            HSpace.gap3,
            HTextField(
              label: h.description,
              hint: h.descriptionHint,
              required: true,
              maxLines: 8,
              minLines: 4,
              error: error('description'),
              onChanged: (v) =>
                  cubit.changed((d) => d.copyWith(description: v)),
            ),
            HSpace.gap4,
            HText(h.contactTitle, style: HTextStyle.titleSm),
            HSpace.gap1,
            HText(
              h.contactBody,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
            HSpace.gap3,
            HTextField(
              label: h.phone,
              initialValue: s.draft.phone,
              required: true,
              keyboardType: TextInputType.phone,
              leadingIcon: HIcons.phone,
              maxLength: ticketPhoneMax,
              autofillHints: const [AutofillHints.telephoneNumber],
              error: error('phone'),
              onChanged: (v) => cubit.changed((d) => d.copyWith(phone: v)),
            ),
            HSpace.gap3,
            HTextField(
              label: h.email,
              initialValue: s.draft.email,
              keyboardType: TextInputType.emailAddress,
              leadingIcon: HIcons.mail,
              error: error('email'),
              onChanged: (v) => cubit.changed((d) => d.copyWith(email: v)),
            ),
            if ((s.draft.admissionNo ?? '').isNotEmpty) ...[
              HSpace.gap2,
              HText(
                h.admissionNo(id: s.draft.admissionNo!),
                style: HTextStyle.bodySm,
                tone: HTextTone.tertiary,
              ),
            ],
            if (general != null) ...[
              HSpace.gap3,
              HText(general, style: HTextStyle.bodySm, tone: HTextTone.danger),
            ],
            HSpace.gap6,
            HButton.filled(
              label: h.send,
              icon: HIcons.send,
              size: HButtonSize.lg,
              loading: s.sending,
              onPressed: () => unawaited(cubit.send()),
            ),
          ],
        ),
      ),
    );
  }
}
