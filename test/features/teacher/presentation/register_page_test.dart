import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_bloc.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_page.dart';

import '../../../helpers/pump_page.dart';
import '../domain/register_rules_test.dart' show openRegister;
import '../teacher_fixtures.dart';
import 'teacher_fakes.dart';
import 'teacher_harness.dart';

void main() {
  final now = DateTime(2026, 12, 1, 8, 30);

  Future<RegisterBloc> pump(
    WidgetTester t,
    FakeRegisterRepository repo, {
    double scale = 1,
    bool dark = false,
  }) async {
    final bloc = RegisterBloc(repo, session: 1, userId: 1, clock: () => now)
      ..add(const RegisterEvent.started());
    await pumpPage(
      t,
      BlocProvider.value(
        value: bloc,
        child: RegisterPage(clock: () => now),
      ),
      textScale: scale,
      dark: dark,
    );
    return bloc;
  }

  /// The open register with its in-college rows first, so they are on
  /// screen.
  SessionRegister sorted() {
    final r = openRegister();
    final inside = [
      for (final s in r.students)
        if (s.defaultState == MarkState.bunk) s,
    ];
    return r.copyWith(
      students: [...inside, ...r.students.where((s) => !inside.contains(s))],
    );
  }

  testWidgets('marks: everyone else present, an exception, send', (t) async {
    final reg = sorted();
    final repo = FakeRegisterRepository(register: reg);
    final bloc = await pump(t, repo);
    final first = reg.students.first;
    expect(find.text('To mark'), findsOneWidget);
    expect(find.text('0'), findsOneWidget); // nobody present yet
    await t.tap(find.text('Rest present'));
    await t.pumpAndSettle();
    final inside = reg.students.where((s) => s.defaultState == MarkState.bunk);
    // The band's figure and the To mark heading's count.
    expect(find.text('${inside.length}'), findsNWidgets(2));
    // Tap the first row's Late.
    await t.tap(find.text('Late').first);
    await t.pumpAndSettle();
    expect(bloc.state.draft[first.student], MarkState.late);
    await t.tap(find.text('Send ${inside.length} marks'));
    await t.pumpAndSettle();
    expect(repo.sent.single.marks, hasLength(inside.length));
    expect(find.textContaining('Sent at 08:30'), findsOneWidget);
  });

  testWidgets('one changed mark reads Send 1 mark', (t) async {
    await pump(t, FakeRegisterRepository(register: sorted()));
    await t.tap(find.text('Late').first);
    await t.pumpAndSettle();
    expect(find.text('Send 1 mark'), findsOneWidget);
  });

  testWidgets('offline: kept on the phone', (t) async {
    final repo = FakeRegisterRepository(register: sorted())
      ..sends.insert(0, res.fail(const Failure.noConnection()));
    await pump(t, repo);
    await t.tap(find.text('Rest present'));
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Send '));
    await t.pumpAndSettle();
    expect(
      find.text("Saved on this phone. Sends when you're back online."),
      findsOneWidget,
    );
    expect(repo.outbox, hasLength(1));
  });

  testWidgets('a refused send says why', (t) async {
    final repo = FakeRegisterRepository(register: sorted())
      ..sends.insert(
        0,
        res.fail(
          const Failure.validation(
            code: 'no_gate_entry',
            message: 'Ali has not come in through the gate.',
          ),
        ),
      );
    await pump(t, repo);
    await t.tap(find.text('Rest present'));
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Send '));
    await t.pumpAndSettle();
    expect(
      find.text('Not sent: Ali has not come in through the gate.'),
      findsOneWidget,
    );
  });

  testWidgets('an exemption: Excused with its cause, Came back', (t) async {
    final repo = FakeRegisterRepository(
      register: fixtureRegister('register_exemption'),
    );
    await pump(t, repo);
    expect(find.text('Came back'), findsOneWidget);
    expect(find.textContaining('Student Affairs & Discipline'), findsOneWidget);
    expect(
      find.textContaining('by Sadia Rehman. Not in the %.'),
      findsOneWidget,
    );
  });

  testWidgets('a closed day reads only, no Send bar', (t) async {
    await pump(
      t,
      FakeRegisterRepository(register: fixtureRegister('register_closed')),
    );
    expect(find.textContaining('This day is closed.'), findsOneWidget);
    expect(find.text('Rest present'), findsNothing);
  });

  testWidgets('a failed first read offers a retry', (t) async {
    await pump(t, FakeRegisterRepository());
    expect(find.text("Couldn't load this register"), findsOneWidget);
  });

  testWidgets('200% text and dark: nothing overflows', (t) async {
    await pump(
      t,
      FakeRegisterRepository(register: sorted()),
      scale: 2,
      dark: true,
    );
    expect(find.text('Rest present'), findsOneWidget);
    expectNoOverflow(t);
  });
}
