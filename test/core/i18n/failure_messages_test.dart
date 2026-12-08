import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';

void main() {
  final t = AppLocale.en.buildSync();

  test('every failure has words; server text only where it helps', () {
    final cases = <Failure, String>{
      const Failure.noConnection(): t.errors.noConnection,
      const Failure.unreachable(): t.errors.unreachable,
      const Failure.timeout(): t.errors.timeout,
      const Failure.unauthenticated(message: 'x'): t.errors.sessionExpired,
      const Failure.forbidden(): t.errors.forbidden,
      const Failure.forbidden(message: 'No access'): 'No access',
      const Failure.notFound(): t.errors.notFound,
      const Failure.validation(code: 'x'): t.errors.invalid,
      const Failure.validation(code: 'x', message: 'Fix it'): 'Fix it',
      const Failure.conflict(): t.errors.conflict,
      const Failure.conflict(message: 'Taken'): 'Taken',
      const Failure.rateLimited(): t.errors.rateLimited,
      const Failure.moduleDisabled(code: 'module_disabled'):
          t.errors.moduleDisabled,
      const Failure.moduleDisabled(code: 'module_disabled', module: 'payroll'):
          t.errors.moduleDisabled,
      const Failure.moduleDisabled(
        code: 'module_disabled',
        module: 'admissions',
      ): t.errors.admissionsClosed,
      const Failure.server(status: 500): t.errors.server,
      const Failure.cancelled(): '',
      const Failure.unknown(): t.common.somethingWentWrong,
    };
    for (final MapEntry(:key, :value) in cases.entries) {
      expect(failureMessage(key, t), value, reason: '$key');
    }
  });

  test('a switched-off module other than admissions is not "admissions"', () {
    final words = failureMessage(
      const Failure.moduleDisabled(
        code: 'module_disabled',
        module: 'staff_leave',
      ),
      t,
    );
    expect(words, isNot(contains('Admissions')));
    expect(words, t.errors.moduleDisabled);
  });

  test('field errors come from validation failures only', () {
    const v = Failure.validation(code: 'x', fieldErrors: {'email': 'Bad'});
    expect(fieldError(v, 'email'), 'Bad');
    expect(fieldError(v, 'name'), isNull);
    expect(fieldError(const Failure.timeout(), 'email'), isNull);
    expect(fieldError(null, 'email'), isNull);
  });
}
