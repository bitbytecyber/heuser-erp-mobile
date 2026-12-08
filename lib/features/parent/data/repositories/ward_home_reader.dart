import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/parent_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_status.dart';
import 'package:heuser_erp_mobile/features/parent/domain/parent_home.dart';

/// Reads Today's six sections for [ward] at once. `today/` decides success;
/// each other section falls back to its copy in [previous] (or stays
/// empty), so a slow or failing endpoint degrades one card, not the screen.
Future<Result<ParentHome>> readWardHome(
  ParentApi api,
  int ward, {
  ParentHome? previous,
}) async {
  final (today, status, standing, steps, meetings, leave) = await (
    api.fetchToday(ward),
    api.fetchStatus(ward),
    api.fetchStanding(ward),
    api.fetchSteps(ward),
    api.fetchMeetings(ward),
    api.fetchLeave(ward),
  ).wait;
  return today.map(
    (t) => ParentHome(
      today: t,
      status: status.valueOrNull ?? previous?.status ?? const WardStatus(),
      standing: standing.valueOrNull ?? previous?.standing,
      steps: steps.valueOrNull?.steps ?? previous?.steps ?? const [],
      meetings:
          meetings.valueOrNull?.meetings ?? previous?.meetings ?? const [],
      leave: leave.valueOrNull ?? previous?.leave,
    ),
  );
}
