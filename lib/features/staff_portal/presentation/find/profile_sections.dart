import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/subjects_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/tally_strip.dart';
import 'package:intl/intl.dart';

/// The student's own phone numbers and emails.
class ContactSection extends StatelessWidget {
  /// Creates the section.
  const ContactSection({required this.student, super.key});

  /// The student.
  final StudentBrief student;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal.student;
    return SectionCard(
      title: t.contact,
      empty: t.noContact,
      rows: [
        for (final c in student.contacts)
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: HText(c, tone: HTextTone.brand),
          ),
      ],
    );
  }
}

/// The guardians: name, relationship, primary contact, how to reach them.
class GuardiansSection extends StatelessWidget {
  /// Creates the section.
  const GuardiansSection({required this.guardians, super.key});

  /// The guardians.
  final List<GuardianBrief> guardians;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal.student;
    return SectionCard(
      title: t.guardians,
      empty: t.noGuardians,
      rows: [
        for (final g in guardians)
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(g.name, style: HTextStyle.titleSm),
                HText(
                  [
                    if (g.relation.isNotEmpty) g.relation,
                    if (g.primary) t.primary,
                  ].join(' · '),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
                for (final c in g.contacts)
                  HText(c, style: HTextStyle.bodySm, tone: HTextTone.brand),
              ],
            ),
          ),
      ],
    );
  }
}

/// The A-Level attendance standing: overall and by subject (the shared
/// card the parent portal draws, written about the student by first name).
class StandingSection extends StatelessWidget {
  /// Creates the section.
  const StandingSection({
    required this.standing,
    required this.firstName,
    super.key,
  });

  /// The standing.
  final AttendanceStanding standing;

  /// The student's name (its first word is used).
  final String firstName;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final o = standing.overall;
    final percent = o.percent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TallyStrip(
          items: [
            (
              figure: percent == null ? '—' : '${percentLabel(percent)}%',
              label: t.staffPortal.student.attendance,
            ),
            (
              figure: '${o.attended}/${o.delivered}',
              label: t.staffPortal.student.classesAttended,
            ),
          ],
        ),
        HSpace.gap2,
        HText(
          t.staffPortal.student.required(
            requirement: '${standing.requirement}',
          ),
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
        if (standing.subjects.isNotEmpty) ...[
          HSpace.gap4,
          SubjectsCard(
            standing: standing.toStanding(),
            wardName: firstName.split(' ').first,
          ),
        ],
      ],
    );
  }
}

/// Discipline records: how many, how many still open.
class DisciplineSection extends StatelessWidget {
  /// Creates the section.
  const DisciplineSection({required this.discipline, super.key});

  /// The figures.
  final DisciplineBrief discipline;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal.student;
    return SectionCard(
      title: t.discipline,
      empty: t.disciplineNone,
      rows: [
        if (discipline.count > 0)
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: HText(
              [
                t.disciplineCount(n: discipline.count),
                if (discipline.open > 0) t.disciplineOpen(n: discipline.open),
              ].join(' · '),
            ),
          ),
      ],
    );
  }
}

/// The fee account: outstanding, billed, paid.
class FeesSection extends StatelessWidget {
  /// Creates the section.
  const FeesSection({required this.fees, super.key});

  /// The figures.
  final FeesBrief fees;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal.student;
    String money(num v) =>
        '${fees.currency} ${NumberFormat.decimalPattern().format(v)}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: HSpace.x2),
          child: HText(t.fees, style: HTextStyle.titleMd),
        ),
        TallyStrip(
          items: [
            (figure: money(fees.outstanding), label: t.outstanding),
            (figure: money(fees.billed), label: t.billed),
            (figure: money(fees.paid), label: t.paid),
          ],
        ),
      ],
    );
  }
}
