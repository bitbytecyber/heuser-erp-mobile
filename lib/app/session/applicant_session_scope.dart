import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_erp_mobile/app/di/injection.dart';
import 'package:heuser_erp_mobile/core/realtime/notifications_socket.dart';
import 'package:heuser_erp_mobile/features/applications/domain/intake_repository.dart';
import 'package:heuser_erp_mobile/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notifications_repository.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/cubit/unread_cubit.dart';
import 'package:heuser_erp_mobile/features/parent/domain/wards_repository.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_cubit.dart';

/// Session-scoped state: the applicant's applications list, the unread
/// badge/socket, and (parent portal) which Ward every screen is about.
///
/// It sits above the router's navigator (in `MaterialApp.builder`) rather
/// than in the shell so that pages pushed on the root navigator (the
/// application detail, which covers the tab bar as on iOS) share it with the
/// tabs. Both are created lazily on first read and torn down when the
/// signed-in user changes.
class ApplicantSessionScope extends StatelessWidget {
  /// Wraps [child].
  const ApplicantSessionScope({required this.child, super.key});

  /// The router's navigator.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final userId = context.select<AuthBloc, int?>(
      (b) => b.state.userOrNull?.id,
    );
    return MultiBlocProvider(
      key: ValueKey(userId),
      providers: [
        BlocProvider(
          create: (_) =>
              ApplicationsBloc(getIt<IntakeRepository>())
                ..add(const ApplicationsEvent.started()),
        ),
        // Lazy: created on the parent portal's first read only.
        BlocProvider(
          create: (_) =>
              WardCubit(getIt<WardsRepository>(), userId: userId ?? 0)
                ..start().ignore(),
        ),
        BlocProvider(
          create: (_) => UnreadCubit(
            getIt<NotificationsRepository>(),
            getIt<NotificationsSocket>(),
          ),
        ),
      ],
      child: child,
    );
  }
}
