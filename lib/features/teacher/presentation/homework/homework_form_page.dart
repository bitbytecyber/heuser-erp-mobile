import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/files/file_source_sheet.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/homework_form_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/homework_form_cubit.dart';

/// "Set homework", a page sheet: the class (only those the teacher may set
/// for), the type, title and instructions, the deadline, what it is marked
/// out of, and files. Closes with the new homework. Reads
/// [HomeworkFormCubit].
class HomeworkFormPage extends StatelessWidget {
  /// Creates the page over the board's [groups] and [types].
  const HomeworkFormPage({
    required this.groups,
    required this.types,
    this.clock = DateTime.now,
    super.key,
  });

  /// Classes the teacher may set homework for.
  final List<HomeworkGroup> groups;

  /// The homework types.
  final List<HomeworkType> types;

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.homework;
    final cubit = context.read<HomeworkFormCubit>();
    return BlocConsumer<HomeworkFormCubit, HomeworkFormState>(
      listenWhen: (a, b) =>
          (a.created == null && b.created != null) ||
          (a.failure == null && b.failure != null),
      listener: (context, s) {
        if (s.created != null) {
          unawaited(HHaptics.success());
          HToast.success(context, t.created);
          Navigator.of(context).pop(s.created);
        } else if (s.failure != null) {
          unawaited(HHaptics.error());
          HToast.error(context, failureMessage(s.failure!, tr));
        }
      },
      builder: (context, s) {
        final today = clock();
        bool has(HomeworkFormProblem p) => s.problems.contains(p);
        return HLargeTitleScaffold(
          title: t.formTitle,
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
            child: HButton.filled(
              label: t.submit,
              loading: s.sending,
              onPressed: s.sending ? null : () => unawaited(cubit.submit()),
            ),
          ),
          children: [
            HSelect<int>(
              label: t.group,
              value: s.group,
              required: true,
              hint: tr.common.choose,
              error: has(HomeworkFormProblem.group) ? t.groupRequired : null,
              options: [
                for (final g in groups)
                  if (g.canSet)
                    HSelectOption(
                      value: g.id,
                      label: classLabel(g.name),
                      subtitle: '${g.subject} · ${g.level}',
                    ),
              ],
              onChanged: (v) => cubit.edit((x) => x.copyWith(group: v)),
            ),
            HSpace.gap3,
            if (types.length > 1) ...[
              HSelect<String>(
                label: t.type,
                value: s.type,
                options: [
                  for (final k in types)
                    HSelectOption(value: k.value, label: k.label),
                ],
                onChanged: (v) => cubit.edit((x) => x.copyWith(type: v)),
              ),
              HSpace.gap3,
            ],
            HTextField(
              initialValue: s.title,
              label: t.titleLabel,
              hint: t.titleHint,
              required: true,
              textCapitalization: TextCapitalization.sentences,
              error: has(HomeworkFormProblem.title) ? t.titleRequired : null,
              onChanged: (v) => cubit.edit((x) => x.copyWith(title: v)),
            ),
            HSpace.gap3,
            HTextField(
              initialValue: s.description,
              label: t.descriptionLabel,
              hint: t.descriptionHint,
              maxLines: 6,
              minLines: 3,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (v) => cubit.edit((x) => x.copyWith(description: v)),
            ),
            HSpace.gap3,
            HDatePicker(
              label: t.dueLabel,
              value: s.due,
              firstDate: DateTime(today.year, today.month, today.day),
              lastDate: today.add(const Duration(days: 365)),
              doneLabel: tr.common.done,
              onChanged: (d) => cubit.edit((x) => x.copyWith(due: endOfDay(d))),
            ),
            HSpace.gap3,
            HTextField(
              initialValue: s.maxMarks,
              label: t.maxMarksLabel,
              helper: t.maxMarksHint,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              error: has(HomeworkFormProblem.maxMarks)
                  ? t.maxMarksInvalid
                  : null,
              onChanged: (v) => cubit.edit((x) => x.copyWith(maxMarks: v)),
            ),
            HSpace.gap4,
            for (final (i, f) in s.files.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: HSpace.x2),
                child: HChip(
                  f.name,
                  icon: HIcons.attach,
                  deleteLabel: tr.common.remove,
                  onDelete: () => cubit.remove(i),
                ),
              ),
            HButton.outline(
              label: t.attach,
              icon: HIcons.attach,
              onPressed: () async {
                final src = await FileSourceSheet.show(context);
                if (src != null) await cubit.pick(src);
              },
            ),
            if (s.failure case final f?) ...[
              HSpace.gap3,
              HText(
                failureMessage(f, tr),
                style: HTextStyle.bodySm,
                tone: HTextTone.danger,
              ),
            ],
          ],
        );
      },
    );
  }
}
