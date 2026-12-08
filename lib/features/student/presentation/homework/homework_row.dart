import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_filters.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';

/// One piece of homework in a batting card: the subject code, the title,
/// subject and teacher, and when it is due (or was handed in / marked);
/// the mark sits on the right once it is in.
class HomeworkRow extends StatelessWidget {
  /// Creates the row.
  const HomeworkRow({
    required this.item,
    required this.now,
    required this.onOpen,
    super.key,
  });

  /// The piece.
  final HomeworkItem item;

  /// The clock the deadline is read against.
  final DateTime now;

  /// Opens it.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final c = context.h.colors;
    final overdue = isOverdue(item, now);
    final when = itemWhen(item, now, t);
    final score = scoreLabel(item, t);
    final who = [item.subject, ?item.teacher].join(' · ');
    // At large text the code tile would squeeze the title into a column.
    final large = MediaQuery.textScalerOf(context).scale(1) > largeTextScale;
    return HPressable(
      onPressed: onOpen,
      pressedScale: 1,
      semanticsLabel: [item.title, who, when, ?score].join(', '),
      excludeChildSemantics: true,
      builder: (context, state) => DecoratedBox(
        decoration: BoxDecoration(color: state.pressed ? c.surfaceAlt : null),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.x3,
            HSpace.x3,
            HSpace.x2,
            HSpace.x3,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!large) ...[
                SubjectCode(code: item.code, subject: item.subject),
                HSpace.hgap3,
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(item.title, style: HTextStyle.titleMd),
                    HText(
                      who,
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                    ),
                    HSpace.gap1,
                    Row(
                      children: [
                        HIcon(
                          whenIcon(item, now),
                          size: HIconSize.sm,
                          tone: overdue ? HTextTone.danger : HTextTone.tertiary,
                        ),
                        HSpace.hgap1,
                        Flexible(
                          child: HText(
                            when,
                            style: HTextStyle.labelMd,
                            tone: overdue
                                ? HTextTone.danger
                                : HTextTone.secondary,
                            tabular: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (score != null) ...[
                HSpace.hgap3,
                HText(score, style: HTextStyle.figure, tabular: true),
              ],
              HSpace.hgap1,
              const Padding(
                padding: EdgeInsets.only(top: HSpace.x1),
                child: HIcon(
                  HIcons.chevronRight,
                  size: HIconSize.sm,
                  tone: HTextTone.tertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The subject's short code on a blush tile ("CHE"), the row's anchor.
class SubjectCode extends StatelessWidget {
  /// Creates the tile.
  const SubjectCode({required this.code, required this.subject, super.key});

  /// `ACC`, `CHE`…; the subject's initials when empty.
  final String code;

  /// The subject's name (for the fallback).
  final String subject;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final text = code.isNotEmpty
        ? code
        : subject
              .split(' ')
              .where((w) => w.isNotEmpty)
              .take(3)
              .map((w) => w[0])
              .join()
              .toUpperCase();
    return ExcludeSemantics(
      child: Container(
        constraints: const BoxConstraints(minWidth: HSpace.x12),
        padding: const EdgeInsets.symmetric(
          horizontal: HSpace.x2,
          vertical: HSpace.x2,
        ),
        decoration: BoxDecoration(
          color: c.brandSoft,
          borderRadius: HRadius.smAll,
        ),
        alignment: Alignment.center,
        child: HText(
          text,
          style: HTextStyle.labelMd,
          color: c.brandStrong,
          weight: FontWeight.w700,
        ),
      ),
    );
  }
}
