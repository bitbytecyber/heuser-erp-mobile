import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/ticket_rules.dart';

import 'support_fixtures.dart';

void main() {
  test('done means resolved or closed, whatever the case', () {
    for (final (s, done) in [
      ('Resolved', true),
      ('closed', true),
      ('Open', false),
      ('Replied', false),
      ('', false),
    ]) {
      expect(
        isTicketDone(Ticket(id: '1', status: s)),
        done,
        reason: s,
      );
    }
  });

  test('status labels are capitalised; blank has none', () {
    expect(
      ticketStatusLabel(const Ticket(id: '1', status: 'PAUSED')),
      'Paused',
    );
    expect(
      ticketStatusLabel(const Ticket(id: '1', status: 'on_hold')),
      'On hold',
    );
    expect(ticketStatusLabel(const Ticket(id: '1')), isNull);
  });

  test('open first, then done, keeping the server order', () {
    final shuffled = [...ticketsFixture().results.reversed];
    expect(ticketsInOrder(shuffled).map((t) => t.id), [
      '0000123',
      '0000124',
      '0000117',
    ]);
  });

  test('unavailable: switch off, Frappe down, hidden route', () {
    expect(
      isHelpdeskUnavailable(
        const Failure.moduleDisabled(code: 'module_disabled'),
      ),
      isTrue,
    );
    expect(isHelpdeskUnavailable(const Failure.server(status: 503)), isTrue);
    expect(isHelpdeskUnavailable(const Failure.notFound()), isTrue);
    expect(isHelpdeskUnavailable(const Failure.server(status: 500)), isFalse);
    expect(isHelpdeskUnavailable(const Failure.noConnection()), isFalse);
  });

  test('placeholder emails are not prefilled', () {
    expect(usableEmail('a.b@nomail.com'), isNull);
    expect(usableEmail(' A@NoMail.COM '), isNull);
    expect(usableEmail(''), isNull);
    expect(usableEmail(null), isNull);
    expect(usableEmail(' student@heuser.test '), 'student@heuser.test');
  });

  test('draft problems mirror the backend limits', () {
    const ok = NewTicket(subject: 'S', description: 'D', phone: '0300');
    expect(ticketProblems(ok), isEmpty);
    expect(ticketProblems(ok.copyWith(subject: ' ', phone: '')), {
      'subject': TicketProblem.required,
      'phone': TicketProblem.required,
    });
    expect(
      ticketProblems(ok.copyWith(subject: 'x' * 256))['subject'],
      TicketProblem.tooLong,
    );
    expect(
      ticketProblems(ok.copyWith(description: 'x' * 20001))['description'],
      TicketProblem.tooLong,
    );
    expect(
      ticketProblems(ok.copyWith(phone: '1' * 65))['phone'],
      TicketProblem.tooLong,
    );
  });
}
