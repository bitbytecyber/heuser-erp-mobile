import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/sync/outbox_sync_cubit.dart';

/// Holds the shell's [OutboxSyncCubit] (created by [create]) over [child],
/// syncs once on start and again whenever the app comes back to the front.
class OutboxSyncScope extends StatefulWidget {
  /// Creates the scope.
  const OutboxSyncScope({required this.create, required this.child, super.key});

  /// Builds the cubit (once, for the shell's lifetime).
  final OutboxSyncCubit Function() create;

  /// The shell.
  final Widget child;

  @override
  State<OutboxSyncScope> createState() => _OutboxSyncScopeState();
}

class _OutboxSyncScopeState extends State<OutboxSyncScope> {
  late final OutboxSyncCubit _cubit = widget.create();
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onResume: () => unawaited(_cubit.sync()),
  );

  @override
  void initState() {
    super.initState();
    _lifecycle; // ignore: unnecessary_statements, creates the listener
    unawaited(_cubit.sync());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      BlocProvider.value(value: _cubit, child: widget.child);
}
