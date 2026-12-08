import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

import '../records_fixtures.dart';

void main() {
  final options = changesFixture().options;

  group('ChangeDraft', () {
    test('complete per category, as the web form', () {
      expect(const ChangeDraft().complete, isFalse);
      expect(const ChangeDraft(addCourse: 15).complete, isTrue);
      expect(
        const ChangeDraft(
          category: ChangeCategory.drop,
          dropCourse: 13,
        ).complete,
        isTrue,
      );
      expect(
        const ChangeDraft(
          category: ChangeCategory.transition,
          dropCourse: 13,
        ).complete,
        isFalse,
      );
      expect(
        const ChangeDraft(
          category: ChangeCategory.transition,
          dropCourse: 13,
          addCourse: 15,
        ).complete,
        isTrue,
      );
      expect(
        const ChangeDraft(
          category: ChangeCategory.teacher,
          teacherSubject: 4,
        ).complete,
        isFalse,
      );
      expect(
        const ChangeDraft(
          category: ChangeCategory.teacher,
          toGroup: 17,
        ).complete,
        isTrue,
      );
    });

    test('a new category starts over but keeps the reason', () {
      const d = ChangeDraft(addCourse: 15, reason: 'Psychology degree');
      final t = d.withCategory(ChangeCategory.teacher);
      expect(
        (t.category, t.addCourse, t.reason),
        (ChangeCategory.teacher, null, 'Psychology degree'),
      );
    });

    test('the body sends only what the category uses', () {
      const d = ChangeDraft(
        category: ChangeCategory.teacher,
        addCourse: 15,
        teacherSubject: 4,
        toGroup: 17,
        reason: ' Thursdays ',
      );
      expect(d.toBody(), {
        'category': 'teacher',
        'drop_course': null,
        'add_course': null,
        'add_course_2': null,
        'to_group': 17,
        'reason': 'Thursdays',
      });
      expect((d.needsAdd, d.needsDrop), (false, false));
    });

    test('rule notes: three subjects for a drop, five for an add', () {
      const drop = ChangeDraft(category: ChangeCategory.drop);
      expect(drop.warning(3), ChangeWarning.belowThree);
      expect(drop.warning(4), isNull);
      expect(const ChangeDraft().warning(5), ChangeWarning.aboveFive);
      expect(const ChangeDraft().warning(4), isNull);
    });

    test('sections of the chosen subject; second choices skip the first', () {
      const d = ChangeDraft(
        category: ChangeCategory.teacher,
        teacherSubject: 4,
      );
      expect(d.sectionsIn(options).map((s) => s.name), [
        'AS CHE – Farhan Khan',
        'AS CHE – Saqib Alauddin',
      ]);
      const t = ChangeDraft(category: ChangeCategory.transition, addCourse: 15);
      expect(
        t.secondChoices(options).map((a) => a.course),
        isNot(contains(15)),
      );
      expect(t.secondChoices(options), hasLength(options.addable.length - 1));
    });

    test('a new request only in the open window with nothing in progress', () {
      expect(canRequestChange(options), isFalse); // request 31 is open
      expect(
        canRequestChange(changesFixture('changes_after').options),
        isFalse,
      );
      expect(canRequestChange(options.copyWith(openRequest: null)), isTrue);
      expect(
        canRequestChange(options.copyWith(openRequest: null, phase: 'late')),
        isFalse,
      );
      expect(canRequestChange(const ChangeOptions()), isFalse);
    });
  });

  group('restrictionOf', () {
    test('none on a plain overview', () {
      expect(restrictionOf(overviewFixture()), isNull);
    });

    test('a suspension, with its reason and date', () {
      final r = restrictionOf(overviewFixture('overview_suspended'))!;
      expect(r.code, RestrictionCode.suspended);
      expect(r.reason, contains('gate pass'));
      expect(r.sinceHasTime, isFalse);
      expect(r.since, DateTime(2026, 11, 30));
    });

    test('in the backend order: suspension, hold, freeze, CRP block', () {
      const o = StudentOverview(
        student: OverviewStudent(),
        hold: {'office': 'Dean', 'since': '2026-11-30T09:00:00+05:00'},
        frozen: {'counsellor': 'Ms A', 'since': '2026-11-30T09:00:00+05:00'},
        crpBlock: {'reason': 'x', 'since': '2026-11-30T09:00:00+05:00'},
      );
      final hold = restrictionOf(o)!;
      expect(
        (hold.code, hold.office, hold.sinceHasTime),
        (RestrictionCode.calledToOffice, 'Dean', true),
      );
      expect(
        restrictionOf(o.copyWith(hold: null))!.code,
        RestrictionCode.portalFrozen,
      );
      expect(
        restrictionOf(o.copyWith(hold: null, frozen: null))!.code,
        RestrictionCode.crpBlocked,
      );
    });
  });

  test('a section without a dash names no teacher', () {
    expect(const OverviewSubject(course: 1, section: 'AS ACC').teacher, isNull);
    expect(const OverviewSubject(course: 1).teacher, isNull);
  });
}
