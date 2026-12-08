import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_rules.dart';

import '../teacher_fixtures.dart';

/// Captured on 2 Dec 2026 as the Issuer and marker `hussham.arshad`, right
/// after the app pulled two A2 BIO students out (Exemption 5, 10:00–11:00,
/// since removed): the register shows them Excused with the cause, and
/// "Came back" is the one other mark offered.
void main() {
  test(
    'an exempted student starts Excused, with the cause, and may come back',
    () {
      final r = fixtureRegister('register_exempted_live');
      final s = r.students.firstWhere((x) => x.exemption != null);
      expect(standing(s), MarkState.excused);
      expect(s.exemption!.label, contains('Sports / Co-curricular'));
      expect(s.exemption!.offCampus, isFalse);
      expect(choicesFor(s, r), [MarkState.excused, MarkState.present]);
      expect(isOpen(s, r), isTrue);
    },
  );
}
