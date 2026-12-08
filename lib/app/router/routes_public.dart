part of 'routes.dart';

// --- public ------------------------------------------------------------------

/// Blank frame while the session is checked.
@TypedGoRoute<SplashRoute>(path: '/')
class SplashRoute extends GoRouteData with $SplashRoute {
  /// Const.
  const SplashRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _fade(state, const SplashPage());
}

/// Welcome.
@TypedGoRoute<WelcomeRoute>(path: '/welcome')
class WelcomeRoute extends GoRouteData with $WelcomeRoute {
  /// Const.
  const WelcomeRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _fade(
    state,
    _withAction(WelcomePage(branding: getIt<BrandingRepository>())),
  );
}

/// Login.
@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  /// Const. [email] prefills the field (the applicant-to-student hand-off).
  const LoginRoute({this.email});

  /// Email to prefill.
  final String? email;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _withAction(LoginPage(initialEmail: email)));
}

/// Signup.
@TypedGoRoute<SignupRoute>(path: '/signup')
class SignupRoute extends GoRouteData with $SignupRoute {
  /// Const.
  const SignupRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _withAction(const SignupPage()));
}

/// Verify email code.
@TypedGoRoute<VerifyEmailRoute>(path: '/verify-email')
class VerifyEmailRoute extends GoRouteData with $VerifyEmailRoute {
  /// Const.
  const VerifyEmailRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _fade(state, _withAction(const VerifyEmailPage()));
}

/// Second factor.
@TypedGoRoute<MfaRoute>(path: '/mfa')
class MfaRoute extends GoRouteData with $MfaRoute {
  /// Const.
  const MfaRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _fade(state, _withAction(const MfaPage()));
}

/// Login by code: request, then confirm.
@TypedGoRoute<LoginCodeRoute>(
  path: '/login-code',
  routes: [TypedGoRoute<LoginCodeConfirmRoute>(path: 'confirm')],
)
class LoginCodeRoute extends GoRouteData with $LoginCodeRoute {
  /// Const.
  const LoginCodeRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _withAction(const LoginCodeRequestPage()));
}

/// Confirm the emailed code.
class LoginCodeConfirmRoute extends GoRouteData with $LoginCodeConfirmRoute {
  /// Const.
  const LoginCodeConfirmRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _fade(state, _withAction(const LoginCodeConfirmPage()));
}

/// Forgot password.
@TypedGoRoute<ForgotPasswordRoute>(path: '/forgot-password')
class ForgotPasswordRoute extends GoRouteData with $ForgotPasswordRoute {
  /// Const.
  const ForgotPasswordRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _withAction(const ForgotPasswordPage()));
}

/// Reset password from an emailed key (`/reset-password?key=…`).
@TypedGoRoute<ResetPasswordRoute>(path: '/reset-password')
class ResetPasswordRoute extends GoRouteData with $ResetPasswordRoute {
  /// Creates the route.
  const ResetPasswordRoute({this.key = ''});

  /// The reset key.
  final String key;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _withAction(ResetPasswordPage(resetKey: key)));
}

/// Unknown social identity: apply or back out.
@TypedGoRoute<SocialChoiceRoute>(path: '/social-choice')
class SocialChoiceRoute extends GoRouteData with $SocialChoiceRoute {
  /// Creates the route with the precheck as extra.
  const SocialChoiceRoute({required this.$extra});

  /// The precheck result.
  final SocialPrecheck $extra;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _withAction(
      SocialChoicePage(precheck: $extra, branding: getIt<BrandingRepository>()),
    ),
  );
}

/// Signed in without a mobile portal.
@TypedGoRoute<NoPortalRoute>(path: '/no-portal')
class NoPortalRoute extends GoRouteData with $NoPortalRoute {
  /// Const.
  const NoPortalRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _fade(
    state,
    NoPortalPage(
      onSignOut: () =>
          context.read<AuthBloc>().add(const AuthEvent.signOutRequested()),
    ),
  );
}
