import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/cubit/unread_cubit.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/pages/notifications_page.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/widgets/notifications_skeleton.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';

class _Bloc extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc;

class _Unread extends MockCubit<UnreadState> implements UnreadCubit;

void main() {
  testWidgets('first load shows the card skeleton, never a spinner', (
    tester,
  ) async {
    final bloc = _Bloc();
    final unread = _Unread();
    when(() => bloc.state).thenReturn(const NotificationsState());
    when(() => unread.state).thenReturn(const UnreadState());
    await pumpPage(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider<NotificationsBloc>.value(value: bloc),
          BlocProvider<UnreadCubit>.value(value: unread),
        ],
        child: NotificationsPage(onOpenLink: (_) => true),
      ),
    );
    expect(find.byType(NotificationsSkeleton), findsOneWidget);
    expect(find.byType(HSkeleton), findsOneWidget);
    expect(find.byType(HSpinner), findsNothing);
  });

  testWidgets('the empty inbox reads for every portal, not only applicants', (
    tester,
  ) async {
    final bloc = _Bloc();
    final unread = _Unread();
    when(() => bloc.state).thenReturn(const NotificationsState(loading: false));
    when(() => unread.state).thenReturn(const UnreadState());
    await pumpPage(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider<NotificationsBloc>.value(value: bloc),
          BlocProvider<UnreadCubit>.value(value: unread),
        ],
        child: NotificationsPage(onOpenLink: (_) => true),
      ),
    );
    expect(
      find.text('New messages from the college will appear here.'),
      findsOneWidget,
    );
    expect(find.textContaining('application'), findsNothing);
  });
}
