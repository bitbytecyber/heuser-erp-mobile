import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/domain/discipline_rules.dart';
import 'package:heuser_erp_mobile/features/student/domain/library_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/widgets/campus_links.dart';

import '../campus_fixtures.dart';

void main() {
  group('discipline', () {
    test('summary of the captured file', () {
      final s = disciplineSummary(disciplineFixture().items);
      expect((s.records, s.open, s.points), (3, 1, 4));
      expect(disciplineSummary(const []), (records: 0, open: 0, points: 0));
    });

    test('severity ranks', () {
      expect(['minor', 'moderate', 'major', 'severe', '??'].map(severityRank), [
        0,
        1,
        2,
        3,
        0,
      ]);
    });
  });

  group('library', () {
    final loans = loansFixture();

    test('days until due, local dates', () {
      expect(daysUntilDue('2026-12-01T20:00:00+05:00', captureDay), 0);
      expect(daysUntilDue('2026-12-06T09:41:13+00:00', captureDay), 5);
      expect(daysUntilDue('2026-11-27T09:41:13+00:00', captureDay), -4);
      expect(daysUntilDue('soon', captureDay), isNull);
    });

    test('overdue: server flag, the sweep, or the date', () {
      expect(loans.items.where((l) => isLoanOverdue(l, captureDay)).length, 2);
      const unswept = LibraryLoan(dueDate: '2026-11-20');
      expect(isLoanOverdue(unswept, captureDay), isTrue);
      const swept = LibraryLoan(dueDate: '2026-12-20', status: 'overdue');
      expect(isLoanOverdue(swept, captureDay), isTrue);
    });

    test('order: longest overdue first, then soonest due', () {
      final shuffled = loans.items.reversed.toList();
      expect(
        loansInOrder(shuffled, captureDay).map((l) => l.title.split(' ').first),
        ['Media', 'Computer', 'Cambridge', 'The'],
      );
    });

    test('a fine is owed only when unpaid and above zero', () {
      expect(owesFine(loans.items.first), isFalse);
      expect(
        owesFine(const LibraryLoan(dueDate: 'x', fineAmount: '40.00')),
        isTrue,
      );
      expect(
        owesFine(
          const LibraryLoan(dueDate: 'x', fineAmount: '40.00', finePaid: true),
        ),
        isFalse,
      );
    });
  });

  group('Me rows', () {
    const all = {
      'library': true,
      'gallery': true,
      'discipline': true,
      'portal': true,
    };
    bool any(String _) => true;

    test('each row needs its switch, the portal API and the capability', () {
      expect(CampusLinks.visible(all, any), (
        library: true,
        gallery: true,
        discipline: true,
      ));
      expect(CampusLinks.visible({...all, 'portal': false}, any), (
        library: false,
        gallery: true,
        discipline: false,
      ));
      expect(
        CampusLinks.visible({...all, 'gallery': false}, any).gallery,
        isFalse,
      );
      expect(
        CampusLinks.visible(all, (c) => c != 'library.view').library,
        isFalse,
      );
      expect(CampusLinks.visible(const {}, any), (
        library: false,
        gallery: false,
        discipline: false,
      ));
    });
  });
}
