import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/grade_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/grade_cubit.dart';

/// Marking one hand-in, in a sheet: what they wrote and sent, the marks out
/// of the maximum (none for feedback-only homework) and feedback. Closes
/// with the result once saved. Reads [GradeCubit].
class GradeSheet extends StatefulWidget {
  /// Creates the sheet.
  const GradeSheet({required this.submission, required this.max, super.key});

  /// The hand-in.
  final Submission submission;

  /// Out of, or `null`.
  final int? max;

  @override
  State<GradeSheet> createState() => _GradeSheetState();
}

class _GradeSheetState extends State<GradeSheet> {
  late final _marks = TextEditingController(
    text: widget.submission.marksObtained?.toString() ?? '',
  );
  late final _feedback = TextEditingController(
    text: widget.submission.feedback,
  );
  bool _tried = false;

  @override
  void dispose() {
    _marks.dispose();
    _feedback.dispose();
    super.dispose();
  }

  void _save() {
    setState(() => _tried = true);
    if (marksProblem(_marks.text, widget.max) != null) {
      unawaited(HHaptics.error());
      return;
    }
    final text = _marks.text.trim();
    unawaited(
      context.read<GradeCubit>().save(
        widget.submission.id,
        marks: widget.max == null || text.isEmpty ? null : int.parse(text),
        feedback: _feedback.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.homework;
    final s = widget.submission;
    final problem = _tried ? marksProblem(_marks.text, widget.max) : null;
    return BlocConsumer<GradeCubit, GradeState>(
      listener: (context, state) {
        if (state is GradeDone) {
          unawaited(HHaptics.success());
          Navigator.of(context).pop(state.result);
        }
      },
      builder: (context, state) => HBottomSheet(
        title: t.gradeTitle(name: s.name),
        closeLabel: tr.common.close,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HText(
              t.theirAnswer,
              style: HTextStyle.labelMd,
              tone: HTextTone.secondary,
            ),
            HSpace.gap1,
            HText(s.text.isEmpty ? t.noAnswer : s.text),
            for (final f in s.attachments)
              HText(
                f.filename,
                style: HTextStyle.bodySm,
                tone: HTextTone.brand,
              ),
            HSpace.gap4,
            if (widget.max != null) ...[
              HTextField(
                controller: _marks,
                label: t.marksLabel(max: widget.max!),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textInputAction: TextInputAction.next,
                error: switch (problem) {
                  null => null,
                  MarksProblem.required => t.marksRequired,
                  MarksProblem.invalid => t.marksRequired,
                  MarksProblem.tooHigh => t.marksTooHigh(max: widget.max!),
                },
                onChanged: (_) => _tried ? setState(() {}) : null,
              ),
              HSpace.gap3,
            ],
            HTextField(
              controller: _feedback,
              label: t.feedbackLabel,
              hint: t.feedbackHint,
              maxLines: 5,
              minLines: 3,
              textCapitalization: TextCapitalization.sentences,
            ),
            if (state case GradeFailed(:final failure)) ...[
              HSpace.gap3,
              HText(
                failureMessage(failure, tr),
                style: HTextStyle.bodySm,
                tone: HTextTone.danger,
              ),
            ],
            HSpace.gap4,
            HButton.filled(
              label: t.gradeSave,
              loading: state is GradeSaving,
              onPressed: state is GradeSaving ? null : _save,
            ),
          ],
        ),
      ),
    );
  }
}
