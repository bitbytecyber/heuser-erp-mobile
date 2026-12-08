import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_file_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// What to do: the teacher's instructions and files.
class InstructionsCard extends StatelessWidget {
  /// Creates the card.
  const InstructionsCard({required this.item, super.key});

  /// The piece (detail).
  final HomeworkItem item;

  @override
  Widget build(BuildContext context) {
    final h = Translations.of(context).student.homework;
    final text = (item.description ?? '').trim();
    return SectionCard(
      title: h.instructions,
      lead: HText(
        text.isEmpty ? h.noInstructions : text,
        style: HTextStyle.bodyLg,
        tone: text.isEmpty ? HTextTone.secondary : HTextTone.primary,
      ),
      rows: [for (final f in item.attachments) FileRow(file: f)],
    );
  }
}

/// The teacher's feedback on a tinted card.
class FeedbackCard extends StatelessWidget {
  /// Creates the card.
  const FeedbackCard({required this.item, super.key});

  /// The piece (detail with feedback).
  final HomeworkItem item;

  @override
  Widget build(BuildContext context) {
    final h = Translations.of(context).student.homework;
    final c = context.h.colors;
    final teacher = item.teacher;
    return HCard(
      elevation: HCardElevation.flat,
      color: c.brandSoft,
      borderColor: c.brandSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              HIcon(HIcons.review, size: HIconSize.sm, color: c.brandStrong),
              HSpace.hgap2,
              Expanded(
                child: HText(
                  teacher == null
                      ? h.feedbackNoTeacher
                      : h.feedback(teacher: teacher),
                  style: HTextStyle.titleSm,
                  color: c.brandStrong,
                ),
              ),
            ],
          ),
          HSpace.gap2,
          HText(item.submission?.feedback ?? '', style: HTextStyle.bodyLg),
        ],
      ),
    );
  }
}

/// A file to open: its name and size; downloads through
/// [HomeworkFileCubit] and opens in the system viewer.
class FileRow extends StatelessWidget {
  /// Creates the row.
  const FileRow({required this.file, this.inset = HSpace.x3, super.key});

  /// The file.
  final HomeworkFile file;

  /// Side padding: the card's rule inset, or `0` inside a padded card.
  final double inset;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final c = context.h.colors;
    final busy = context.select<HomeworkFileCubit, bool>(
      (cubit) => cubit.state.busy.contains(file.url),
    );
    final lower = file.filename.toLowerCase();
    final icon = lower.endsWith('.pdf')
        ? HIcons.pdf
        : RegExp(r'\.(jpe?g|png|gif|webp|heic|heif)$').hasMatch(lower)
        ? HIcons.gallery
        : HIcons.file;
    final size = fileSizeLabel(file.size, t);
    return HPressable(
      onPressed: busy
          ? null
          : () => context.read<HomeworkFileCubit>().open(file),
      pressedScale: 1,
      semanticsLabel: [file.filename, if (size.isNotEmpty) size].join(', '),
      excludeChildSemantics: true,
      builder: (context, state) => DecoratedBox(
        decoration: BoxDecoration(color: state.pressed ? c.surfaceAlt : null),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: inset, vertical: HSpace.x3),
          child: Row(
            children: [
              HIcon(icon, tone: HTextTone.secondary),
              HSpace.hgap3,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(file.filename, style: HTextStyle.titleSm),
                    if (size.isNotEmpty)
                      HText(
                        size,
                        style: HTextStyle.bodySm,
                        tone: HTextTone.secondary,
                        tabular: true,
                      ),
                  ],
                ),
              ),
              HSpace.hgap2,
              if (busy)
                const HSpinner()
              else
                const HIcon(
                  HIcons.download,
                  size: HIconSize.sm,
                  tone: HTextTone.tertiary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
