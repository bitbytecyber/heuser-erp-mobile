import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/mark_style.dart';

void main() {
  test('a bunk is told apart from an absence by its shape', () {
    expect(MarkKind.bunk.dotShape, BoxShape.rectangle);
    expect(MarkKind.absent.dotShape, BoxShape.circle);
  });

  test('the five everyday marks never look alike', () {
    const kinds = [
      MarkKind.present,
      MarkKind.late,
      MarkKind.absent,
      MarkKind.bunk,
      MarkKind.excused,
    ];
    final seen = <(Object, BoxShape)>{};
    for (final k in kinds) {
      expect(seen.add((k.tone, k.dotShape)), isTrue, reason: '$k');
    }
  });
}
