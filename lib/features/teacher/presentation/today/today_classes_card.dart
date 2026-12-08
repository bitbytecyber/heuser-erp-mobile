import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_week.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ops_session.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Today's classes on a flat hairline card: the start in the figure face,
/// the class, room and how many students, and, for a marker, where its
/// register stands. A class with a register on the caller's rota opens it.
class TodayClassesCard extends StatelessWidget {
  /// Creates the card.
  const TodayClassesCard({
    required this.title,
    required this.classes,
    required this.registers,
    required this.onRegister,
    super.key,
  });

  /// "Today's classes".
  final String title;

  /// The classes, in start order.
  final List<MyClass> classes;

  /// Registers on the caller's rota, by class.
  final Map<int, OpsSession> registers;

  /// Opens a class's register.
  final void Function(MyClass c) onRegister;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.today;
    return SectionCard(
      title: title,
      empty: t.noClassesToday,
      rows: [
        for (final k in classes)
          _ClassRow(
            k: k,
            register: registers[k.id],
            onTap: registers.containsKey(k.id) ? () => onRegister(k) : null,
          ),
      ],
    );
  }
}

class _ClassRow extends StatelessWidget {
  const _ClassRow({required this.k, required this.register, this.onTap});
  final MyClass k;
  final OpsSession? register;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.today;
    final where = [
      if ((k.room ?? '').isNotEmpty) k.room!,
      if (k.kind.isNotEmpty && k.kind != 'Theory') k.kind,
      t.students(n: k.students),
    ].join(' · ');
    final pill = switch (register) {
      null => null,
      final r when k.cancelled || r.isCancelled => (
        t.registerCancelled,
        HTone.neutral,
      ),
      final r when r.isMarked => (t.registerTaken, HTone.success),
      final r when r.state == 'partial' => (t.registerPartly, HTone.brand),
      _ => (t.registerToTake, HTone.brand),
    };
    final row = Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              HText(
                hhmm(minutesOf(k.startsAt) ?? 0),
                style: HTextStyle.figure,
                weight: FontWeight.w700,
                tone: k.cancelled ? HTextTone.tertiary : HTextTone.primary,
                tabular: true,
              ),
              HText(
                hhmm(minutesOf(k.endsAt) ?? 0),
                style: HTextStyle.bodySm,
                tone: HTextTone.tertiary,
                tabular: true,
              ),
            ],
          ),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(
                  classLabel(k.group.isEmpty ? k.section : k.group),
                  style: HTextStyle.titleSm,
                  strike: k.cancelled,
                  tone: k.cancelled ? HTextTone.secondary : HTextTone.primary,
                ),
                HText(
                  where,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
                if (k.substitute || pill != null)
                  Padding(
                    padding: const EdgeInsets.only(top: HSpace.x1),
                    child: Wrap(
                      spacing: HSpace.x2,
                      runSpacing: HSpace.x1,
                      children: [
                        if (k.substitute) HStatusPill(t.substitute),
                        if (pill case (final label, final tone))
                          HStatusPill(label, tone: tone),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          if (onTap != null)
            const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
        ],
      ),
    );
    return onTap == null
        ? row
        : HPressable(onPressed: onTap, pressedScale: 1, builder: (_, _) => row);
  }
}
