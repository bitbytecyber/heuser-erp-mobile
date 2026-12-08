import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';

/// A delivery channel as the student sees it. "In the app" covers two wire
/// transports: the inbox (`in_app`) and its live feed (`websocket`), which
/// are always written together.
enum PrefTransport {
  /// The inbox and its live updates.
  inApp(['in_app', 'websocket']),

  /// Push to this phone.
  push(['push']),

  /// Email.
  email(['email']);

  PrefTransport(this.wire);

  /// The backend transports this channel stands for (the first is the one
  /// read back).
  final List<String> wire;
}

/// One category × channel switch, resolved like the web's
/// `preference-matrix.ts` (and the backend's
/// `PreferenceService.is_transport_enabled`).
class PrefCell {
  /// Creates a cell.
  const PrefCell({
    required this.transport,
    required this.enabled,
    required this.locked,
    required this.offered,
  });

  /// The channel.
  final PrefTransport transport;

  /// What the student will get.
  final bool enabled;

  /// The college requires the category ("Required by the college").
  final bool locked;

  /// The college sends this category on this channel at all.
  final bool offered;

  /// The student may flip it.
  bool get editable => !locked && offered;
}

/// The college sends [category] on [wire] (an empty default list means the
/// backend default: `in_app` + `websocket`).
bool offeredOn(NotificationCategory category, String wire) {
  final defaults = category.defaultTransports;
  if (defaults.isEmpty) return wire == 'in_app' || wire == 'websocket';
  return defaults.contains(wire);
}

/// Whether [category] reaches the student on [wire], in order: required by
/// the college → the student's row for the category → their global row for
/// the transport → the category's defaults → `in_app`/`websocket`.
bool resolveEnabled(
  NotificationCategory category,
  String wire,
  List<PreferenceRow> rows,
) {
  if (!category.allowUserDisable) return true;
  bool? find(String? key) {
    for (final r in rows) {
      if (r.categoryKey == key && r.transport == wire) return r.enabled;
    }
    return null;
  }

  return find(category.key) ?? find(null) ?? offeredOn(category, wire);
}

/// The cell for [category] on [transport]. A channel the college does not
/// offer is shown off and cannot be changed.
PrefCell cellFor(
  NotificationCategory category,
  PrefTransport transport,
  List<PreferenceRow> rows,
) {
  final wire = transport.wire.first;
  final offered = offeredOn(category, wire);
  return PrefCell(
    transport: transport,
    enabled: offered && resolveEnabled(category, wire, rows),
    locked: !category.allowUserDisable,
    offered: offered,
  );
}

/// Every visible cell of [category], in [PrefTransport] order.
List<PrefCell> cellsFor(
  NotificationCategory category,
  List<PreferenceRow> rows,
) => [for (final t in PrefTransport.values) cellFor(category, t, rows)];

/// The rows to `PUT` when the student sets [category] on [transport] to
/// [enabled]: one per offered wire transport; nothing for a locked or
/// unoffered cell.
List<PreferenceRow> rowsToWrite(
  NotificationCategory category,
  PrefTransport transport, {
  required bool enabled,
}) {
  if (!category.allowUserDisable) return const [];
  return [
    for (final wire in transport.wire)
      if (offeredOn(category, wire))
        PreferenceRow(
          categoryKey: category.key,
          transport: wire,
          enabled: enabled,
        ),
  ];
}

/// [rows] with [writes] upserted by (category, transport).
List<PreferenceRow> upsertRows(
  List<PreferenceRow> rows,
  List<PreferenceRow> writes,
) {
  bool same(PreferenceRow a, PreferenceRow b) =>
      a.categoryKey == b.categoryKey && a.transport == b.transport;
  return [
    for (final r in rows)
      if (!writes.any((w) => same(w, r))) r,
    ...writes,
  ];
}
