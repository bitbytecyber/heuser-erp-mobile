import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';

import '../../../features/student/student_fixtures.dart';

void main() {
  final standing = homeFixture('home').standing!;

  group('thresholdMarks', () {
    test('requirement and the ladder step below it', () {
      expect(thresholdMarks(85, [95, 90, 85, 75, 70]), [75, 85]);
    });
    test('requirement alone when nothing is below it', () {
      expect(thresholdMarks(70, [95, 90, 85, 75, 70]), [70]);
      expect(thresholdMarks(85, const []), [85]);
    });
    test('requirement missing from the ladder is still marked', () {
      expect(thresholdMarks(80, [95, 75, 70]), [75, 80]);
    });
  });

  group('lowestOpenFlagLevel', () {
    final flagged = homeFixture('home_flagged').standing!.subjects;

    test('the lowest level among open flags (captured payload)', () {
      expect(
        {for (final x in flagged) x.name: lowestOpenFlagLevel(x)},
        {
          'Business Studies': 90,
          'Chemistry': 95,
          'Computer Science': 95,
          'Physics': 95,
        },
      );
    });

    test('none, or rows without a level', () {
      expect(lowestOpenFlagLevel(standing.subjects.first), isNull);
      expect(
        lowestOpenFlagLevel(
          const AttendanceFigures(
            openFlags: [
              'opaque',
              {'level': null},
            ],
          ),
        ),
        isNull,
      );
    });
  });

  test('flagNotes: each open level once, highest first, verbatim', () {
    expect(flagNotes(homeFixture('home_flagged').standing!), [
      (level: 95, action: 'Early warning email to the student and parents.'),
      (
        level: 90,
        action: 'Written warning to the parents; on the weekly report.',
      ),
    ]);
    expect(flagNotes(standing), isEmpty);
    final odd = standing.copyWith(
      subjects: const [
        AttendanceFigures(
          openFlags: [
            'opaque',
            {'level': 'x'},
            {'level': 90},
            {'level': 90, 'action': 'Later text wins over none.'},
          ],
        ),
      ],
    );
    expect(flagNotes(odd), [(level: 90, action: 'Later text wins over none.')]);
  });

  group('lineNotes', () {
    final flagged = homeFixture('home_flagged').standing!;

    test('requirement, the lower bar line and open flags, from the ladder', () {
      final notes = lineNotes(flagged)!;
      expect(notes.map((n) => n.level), [95, 90, 85, 75]);
      expect(notes.where((n) => n.requirement).map((n) => n.level), [85]);
      expect(notes[2].action, startsWith('Formal flag: parent meeting'));
      expect(
        notes.first.action,
        'Early warning email to the student and parents.',
      );
    });

    test('without open flags: just the two bar lines', () {
      final clean = flagged.copyWith(
        subjects: [for (final x in flagged.subjects) x.copyWith(openFlags: [])],
      );
      expect(lineNotes(clean)!.map((n) => n.level), [85, 75]);
    });

    test('an older payload with no ladder gives null (use flagNotes)', () {
      expect(lineNotes(standing), isNull);
      expect(lineNotes(flagged.copyWith(ladder: null)), isNull);
    });

    test('openFlagLevels keeps numeric levels only', () {
      const s = AttendanceFigures(
        openFlags: [
          {'level': 95},
          'opaque',
          {'level': 90.0},
        ],
      );
      expect(openFlagLevels(s).toList(), [95, 90]);
    });
  });

  test('percentLabel rounds down', () {
    expect(percentLabel(100), '100');
    expect(percentLabel(84.6), '84');
    expect(percentLabel(0), '0');
  });

  group('recoveryHint', () {
    test('everyone above: the subject with the fewest classes to spare', () {
      final s = standing.copyWith(
        subjects: [
          standing.subjects[0],
          standing.subjects[1].copyWith(canMiss: 1, nextThreshold: 90),
          standing.subjects[2],
        ],
      );
      expect(recoveryHint(s), const CanMissHint('English', 1, 90));
    });

    test('fixture: ties keep the table order', () {
      expect(recoveryHint(standing), const CanMissHint('Biology', 4, 95));
    });

    test('the worst subject below the requirement wins', () {
      final s = standing.copyWith(
        subjects: [
          standing.subjects[0].copyWith(percent: 82, belowRequirement: true),
          standing.subjects[1].copyWith(percent: 78, belowRequirement: true),
          standing.subjects[2],
        ],
      );
      expect(recoveryHint(s), const BelowRequirementHint('English', 85));
    });

    test('pending subjects and missing figures say nothing', () {
      final s = standing.copyWith(
        subjects: const [
          AttendanceFigures(name: 'Law', activatesIn: 3),
          AttendanceFigures(name: 'Art', percent: 100),
        ],
      );
      expect(recoveryHint(s), isNull);
      expect(s.subjects.first.pending, isTrue);
      expect(s.subjects.last.pending, isFalse);
    });

    test('hints compare by value', () {
      expect(
        const CanMissHint('A', 1, 95).hashCode,
        const CanMissHint('A', 1, 95).hashCode,
      );
      expect(
        const BelowRequirementHint('A', 85).hashCode,
        const BelowRequirementHint('A', 85).hashCode,
      );
      expect(
        const CanMissHint('A', 1, 95),
        isNot(const CanMissHint('A', 2, 95)),
      );
    });
  });
}
