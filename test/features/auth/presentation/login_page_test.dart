import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/cubit/auth_action_cubit.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/pages/login_page.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';

class _Repo extends Mock implements AuthRepository;

void main() {
  testWidgets('the two links fit at the largest text size', (tester) async {
    // iPhone 17 Pro: 402×874 pt.
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => AuthActionCubit(_Repo()),
        child: const LoginPage(initialEmail: 'student@example.com'),
      ),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.text(t.auth.forgotPassword), findsOneWidget);
    expect(find.text(t.auth.signInWithCode), findsOneWidget);
  });
}
