import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/change_form_cubit.dart';

/// "What are you asking for?": the four categories with their hints.
class CategoryChoice extends StatelessWidget {
  /// Creates the group.
  const CategoryChoice({
    required this.value,
    required this.onChanged,
    super.key,
  });

  /// The chosen category.
  final ChangeCategory value;

  /// Picks one.
  final ValueChanged<ChangeCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.changes.form;
    final items = [
      (ChangeCategory.add, t.add, t.addHint),
      (ChangeCategory.drop, t.drop, t.dropHint),
      (ChangeCategory.transition, t.transition, t.transitionHint),
      (ChangeCategory.teacher, t.teacher, t.teacherHint),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(t.what, style: HTextStyle.labelMd),
        HSpace.gap2,
        for (final (c, label, hint) in items)
          HRadio<ChangeCategory>(
            value: c,
            groupValue: value,
            onChanged: onChanged,
            label: label,
            description: hint,
          ),
      ],
    );
  }
}

/// The subject pickers the category needs (§21.1), and the rule note for
/// the choice (§19).
class ChangeSubjectFields extends StatelessWidget {
  /// Creates the fields.
  const ChangeSubjectFields({
    required this.options,
    required this.draft,
    required this.cubit,
    super.key,
  });

  /// What can be asked for.
  final ChangeOptions options;

  /// The form so far.
  final ChangeDraft draft;

  /// Edits it.
  final ChangeFormCubit cubit;

  /// "None" in the second-choice picker (course ids start at 1).
  static const _none = 0;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.changes.form;
    final o = options;
    final d = draft;
    final held = [
      for (final h in o.held) HSelectOption(value: h.course, label: h.name),
    ];
    final addable = [
      for (final a in o.addable) HSelectOption(value: a.course, label: a.name),
    ];
    final sections = d.sectionsIn(o);
    final warning = switch (d.warning(o.count)) {
      ChangeWarning.belowThree => t.belowThree,
      ChangeWarning.aboveFive => t.aboveFive,
      null => null,
    };
    Widget select(
      String label,
      List<HSelectOption<int>> options,
      int? value,
      ValueChanged<int> onChanged, {
      String? helper,
      bool enabled = true,
    }) => Padding(
      padding: const EdgeInsets.only(top: HSpace.x3),
      child: HSelect<int>(
        label: label,
        sheetTitle: label,
        hint: tr.common.choose,
        searchHint: tr.common.search,
        options: options,
        value: value,
        helper: helper,
        enabled: enabled,
        onChanged: onChanged,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (d.needsDrop) select(t.leave, held, d.dropCourse, cubit.dropChanged),
        if (d.needsAdd) select(t.join, addable, d.addCourse, cubit.addChanged),
        if (d.category == ChangeCategory.transition)
          select(
            t.second,
            [
              HSelectOption(value: _none, label: t.none),
              for (final a in d.secondChoices(o))
                HSelectOption(value: a.course, label: a.name),
            ],
            d.addCourse2 ?? _none,
            (v) => cubit.secondChanged(v == _none ? null : v),
            helper: t.secondHint,
          ),
        if (d.category == ChangeCategory.teacher) ...[
          select(
            t.subject,
            [
              for (final h in o.held)
                HSelectOption(
                  value: h.course,
                  label: h.section == null
                      ? h.name
                      : t.subjectNow(name: h.name, section: h.section!),
                ),
            ],
            d.teacherSubject,
            cubit.teacherSubjectChanged,
          ),
          select(
            t.moveTo,
            [
              for (final s in sections)
                HSelectOption(value: s.id, label: s.name),
            ],
            d.toGroup,
            cubit.sectionChanged,
            enabled: d.teacherSubject != null && sections.isNotEmpty,
            helper: d.teacherSubject != null && sections.isEmpty
                ? t.noOtherSection
                : null,
          ),
        ],
        if (warning != null) ...[
          HSpace.gap3,
          HCard(
            elevation: HCardElevation.flat,
            color: context.h.colors.infoSoft,
            borderColor: context.h.colors.infoSoft,
            child: HText(warning, style: HTextStyle.bodySm),
          ),
        ],
      ],
    );
  }
}
