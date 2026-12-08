import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/format/format_checks.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Who the student is: initials, name, ID and the year's programme line.
class OverviewHeader extends StatelessWidget {
  /// Creates the header.
  const OverviewHeader({required this.overview, super.key});

  /// The overview.
  final StudentOverview overview;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.overview;
    final o = overview;
    final line = [
      o.program,
      o.year,
      o.campus,
    ].whereType<String>().where((s) => s.trim().isNotEmpty).join(' · ');
    final avatar = HAvatar(name: o.student.name, size: HAvatarSize.lg);
    final who = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HText(o.student.name, style: HTextStyle.headlineSm),
        HText(
          t.studentId(id: o.student.stdId),
          tone: HTextTone.secondary,
          tabular: true,
        ),
        if (line.isNotEmpty)
          HText(line, style: HTextStyle.bodySm, tone: HTextTone.secondary),
      ],
    );
    // Above 1.35× text the avatar sits above the name, which keeps the width.
    final stacked = MediaQuery.textScalerOf(context).scale(1) > 1.35;
    return HCard(
      elevation: HCardElevation.flat,
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [avatar, HSpace.gap3, who],
            )
          : Row(
              children: [
                avatar,
                HSpace.hgap4,
                Expanded(child: who),
              ],
            ),
    );
  }
}

/// "Your subjects": each with its teacher (section) and lab group. A row
/// opens the subject's attendance when [onOpen] is given (not while a
/// Restriction is in force).
class OverviewSubjects extends StatelessWidget {
  /// Creates the card.
  const OverviewSubjects({required this.overview, this.onOpen, super.key});

  /// The overview.
  final StudentOverview overview;

  /// Opens a subject.
  final ValueChanged<OverviewSubject>? onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.overview;
    final n = overview.subjects.length;
    return SectionCard(
      title: t.subjectsTitle,
      empty: t.noSubjects,
      lead: n == 0
          ? null
          : HText(
              t.subjectCount(n: n),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
      rows: [for (final s in overview.subjects) _SubjectRow(s, onOpen)],
    );
  }
}

class _SubjectRow extends StatelessWidget {
  const _SubjectRow(this.subject, this.onOpen);
  final OverviewSubject subject;
  final ValueChanged<OverviewSubject>? onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.overview;
    final s = subject;
    final teacher = s.teacher;
    final lines = [
      if (s.section == null)
        t.noSection
      else if (teacher != null)
        t.teacher(name: teacher)
      else
        t.section(name: s.section!),
      if (s.labGroup != null) t.labGroup(name: s.labGroup!),
    ];
    Widget body({bool pressed = false}) => DecoratedBox(
      decoration: BoxDecoration(
        color: pressed ? context.h.colors.surfaceAlt : null,
      ),
      child: Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(s.name, style: HTextStyle.titleSm),
                  for (final l in lines)
                    HText(
                      l,
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                    ),
                ],
              ),
            ),
            if (onOpen != null) ...[
              HSpace.hgap2,
              const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
            ],
          ],
        ),
      ),
    );
    if (onOpen == null) return body();
    return HPressable(
      onPressed: () => onOpen!(s),
      pressedScale: 1,
      semanticsLabel: [s.name, ...lines].join(', '),
      excludeChildSemantics: true,
      builder: (context, state) => body(pressed: state.pressed),
    );
  }
}

/// The contact details on the student's profile.
class ContactCard extends StatelessWidget {
  /// Creates the card.
  const ContactCard({required this.contact, this.onEdit, super.key});

  /// The details.
  final ProfileContact contact;

  /// Opens "Edit your details" (when the student may edit them).
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.overview;
    final c = contact;
    String or(String v) => v.isEmpty ? t.notGiven : v;
    String phone(String v) => FormatChecks.showPhone(v);
    final emergency = c.emergencyContact.isEmpty
        ? t.notGiven
        : c.emergencyRelation.isEmpty
        ? phone(c.emergencyContact)
        : t.emergencyWith(
            phone: phone(c.emergencyContact),
            relation: c.emergencyRelation,
          );
    return SectionCard(
      title: t.contactTitle,
      rows: [
        for (final (label, value) in [
          (t.email, or(c.email)),
          (t.phone, or(phone(c.phone))),
          (t.address, or(c.address)),
          (t.emergency, emergency),
        ])
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: HKeyValue(
              label: label,
              value: value,
              valueStyle: HTextStyle.bodyMd,
            ),
          ),
        if (onEdit != null)
          HListTile(icon: HIcons.edit, title: t.editDetails, onTap: onEdit),
      ],
    );
  }
}
