part of 'routes.dart';

// --- Me → My work: the staff member's own HR area (Teacher and Staff portals) --
//
// The staff_self feature's pages (leave, payslips, attendance, card, HR
// notices and meetings, complaints for HR), composed here under `/work`, a
// path no portal owns, so the Teacher and the Staff portal's Me push the same
// routes over their shells. Counselling's routes sit beside them.

/// My leave.
@TypedGoRoute<WorkMyLeaveRoute>(path: '/work/my-leave')
class WorkMyLeaveRoute extends GoRouteData with $WorkMyLeaveRoute {
  /// Const.
  const WorkMyLeaveRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<StaffLeaveRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<MyLeave>(
              cached: () => repo.cachedLeave(userId: userId),
              fetch: () => repo.fetchLeave(userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => LeaveActions(repo)),
        ],
        child: Builder(
          builder: (context) => StaffLeavePage(
            onApply: () async {
              final read = context.read<ReadCubit<MyLeave>>();
              final leave = switch (read.state) {
                ReadReady(:final value) => value,
                _ => const MyLeave(),
              };
              final made = await WorkApplyLeaveRoute($extra: leave)
                  .push<StaffLeaveRequest>(context);
              if (made != null) await read.refresh();
            },
          ),
        ),
      ),
    );
  }
}

/// "Apply for leave", a page sheet over the leave as read.
@TypedGoRoute<WorkApplyLeaveRoute>(path: '/work/my-leave-apply')
class WorkApplyLeaveRoute extends GoRouteData with $WorkApplyLeaveRoute {
  /// Creates the route.
  const WorkApplyLeaveRoute({this.$extra});

  /// Types and balances as read.
  final MyLeave? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final now = DateTime.now();
    return _sheet(
      state,
      BlocProvider(
        create: (_) => StaffLeaveFormCubit(
          getIt<StaffLeaveRepository>(),
          userId: _userId(context),
          today: DateTime(now.year, now.month, now.day),
        ),
        child: StaffLeaveFormPage(leave: $extra ?? const MyLeave()),
      ),
    );
  }
}

/// My payslips.
@TypedGoRoute<WorkPayslipsRoute>(
  path: '/work/payslips',
  routes: [TypedGoRoute<WorkPayslipRoute>(path: ':id')],
)
class WorkPayslipsRoute extends GoRouteData with $WorkPayslipsRoute {
  /// Const.
  const WorkPayslipsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<PayslipsRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<Payslips>(
          cached: () => repo.cachedPayslips(userId: userId),
          fetch: () => repo.fetchPayslips(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => PayslipsPage(
            onOpen: (p) =>
                WorkPayslipRoute(id: p.id, $extra: p).push<void>(context),
          ),
        ),
      ),
    );
  }
}

/// One payslip.
class WorkPayslipRoute extends GoRouteData with $WorkPayslipRoute {
  /// Creates the route for payslip [id].
  const WorkPayslipRoute({required this.id, this.$extra});

  /// The payslip.
  final String id;

  /// The payslip as listed.
  final Payslip? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<PayslipsRepository>();
    final listed = $extra;
    Payslip? find(Payslips? list) =>
        list?.results.where((p) => p.id == id).firstOrNull;
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<Payslip>(
              cached: () async =>
                  listed ?? find(await repo.cachedPayslips(userId: userId)),
              fetch: () async =>
                  (await repo.fetchPayslips(userId: userId)).flatMap(
                    (l) => switch (find(l)) {
                      final p? => ok(p),
                      null => fail<Payslip>(const Failure.notFound()),
                    },
                  ),
            )..start().ignore(),
          ),
          BlocProvider(
            create: (_) => PayslipPdfCubit(repo.pdf, getIt<DocumentOpener>()),
          ),
        ],
        child: PayslipPage(summary: listed ?? Payslip(id: id)),
      ),
    );
  }
}

/// My attendance.
@TypedGoRoute<WorkMyAttendanceRoute>(path: '/work/my-attendance')
class WorkMyAttendanceRoute extends GoRouteData with $WorkMyAttendanceRoute {
  /// Const.
  const WorkMyAttendanceRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => GateMonthCubit(
        getIt<StaffHrRepository>(),
        userId: _userId(context),
        today: DateTime.now(),
      )..start().ignore(),
      child: const MyAttendancePage(),
    ),
  );
}

/// My staff card.
@TypedGoRoute<WorkStaffCardRoute>(path: '/work/my-card')
class WorkStaffCardRoute extends GoRouteData with $WorkStaffCardRoute {
  /// Const.
  const WorkStaffCardRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<StaffHrRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<StaffCardBundle>(
          cached: () => repo.cachedCard(userId: userId),
          fetch: () => repo.fetchCard(userId: userId),
        )..start().ignore(),
        child: StaffCardPage(
          campus: getIt<BrandingRepository>().current.displayName,
        ),
      ),
    );
  }
}

/// HR notices and meetings.
@TypedGoRoute<WorkHrRoute>(path: '/work/hr')
class WorkHrRoute extends GoRouteData with $WorkHrRoute {
  /// Const.
  const WorkHrRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<StaffHrRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<MyHr>(
          cached: () => repo.cachedHr(userId: userId),
          fetch: () => repo.fetchHr(userId: userId),
        )..start().ignore(),
        child: const HrNoticesPage(),
      ),
    );
  }
}

/// Me → My work: the staff member's own HR rows, each only while its module
/// switch is on (leave also needs the `portal` switch its endpoints sit
/// behind) and, for complaints, with HR's capability.
Widget _staffLinks(BuildContext context, Map<String, bool> flags) {
  bool on(String key) => flags[key] ?? false;
  VoidCallback? go(GoRouteData route, {bool allowed = true}) =>
      allowed ? () => route.push<void>(context) : null;
  return StaffMeLinks(
    onLeave: go(
      const WorkMyLeaveRoute(),
      allowed: on('staff_leave') && on('portal'),
    ),
    onPayslips: go(const WorkPayslipsRoute(), allowed: on('payroll')),
    onAttendance: go(const WorkMyAttendanceRoute()),
    onCard: go(const WorkStaffCardRoute(), allowed: on('id_cards')),
    onHr: go(const WorkHrRoute()),
    onComplaints: go(
      const WorkComplaintsRoute(),
      allowed: _abilities(context).has('hr_complaint.view'),
    ),
  );
}
