import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/app/router/auth_redirect.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/cubit/auth_action_cubit.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/pages/signup_page.dart';
import 'package:mocktail/mocktail.dart';

class _Repo extends Mock implements AuthRepository;

void main() {
  testWidgets('"Sign in" under the form opens the login page', (tester) async {
    // iPhone 17 Pro: 402×874 pt, home indicator inset.
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3
      ..padding = const FakeViewPadding(top: 186, bottom: 102);
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: RoutePaths.welcome,
      routes: [
        GoRoute(
          path: RoutePaths.welcome,
          builder: (_, _) => const Text('welcome'),
        ),
        GoRoute(
          path: RoutePaths.signup,
          builder: (_, _) => BlocProvider(
            create: (_) => AuthActionCubit(_Repo()),
            child: const SignupPage(),
          ),
        ),
        GoRoute(
          path: RoutePaths.login,
          builder: (_, _) => const Text('login page'),
        ),
      ],
    );
    final data = HThemeData.fromPreset(
      kHeuserClassic,
      dark: false,
      reduceMotion: true,
    );
    await tester.pumpWidget(
      TranslationProvider(
        child: CupertinoApp.router(
          routerConfig: router,
          builder: (context, child) =>
              HThemeScope(animate: false, data: data, child: child!),
        ),
      ),
    );
    unawaited(router.push(RoutePaths.signup));
    await tester.pumpAndSettle();

    await tester.tap(find.text(t.auth.signIn).last);
    await tester.pumpAndSettle();

    expect(find.text('login page'), findsOneWidget);
  });
}
