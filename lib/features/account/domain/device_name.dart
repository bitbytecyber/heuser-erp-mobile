/// What kind of device a session runs on (picks the icon).
enum DeviceKind {
  /// A phone or tablet.
  phone,

  /// A desktop or laptop browser.
  computer,

  /// A script or something unrecognised.
  other,
}

/// A signed-in device in words: the `client` (`null` for this college's own
/// app, which the page names itself) and the `platform` it runs on.
typedef DeviceName = ({
  bool heuserApp,
  String? client,
  String? platform,
  DeviceKind kind,
});

/// Reads a session's `User-Agent`: this app's own
/// (`HeuserApp/1.2.0 (48) iOS/18.7 (iPhone15,3) Dart/3.13`), a browser, or a
/// script.
DeviceName deviceNameOf(String userAgent) {
  final ua = userAgent.trim();
  final app = RegExp(
    r'^HeuserApp/\S+(?: \(\d+\))?(?: (Android|iOS)/(\S+)(?: \(([^)]*)\))?)?',
  ).firstMatch(ua);
  if (app != null) {
    final os = app.group(1);
    final release = app.group(2);
    final model = app.group(3) ?? '';
    final device = os == 'iOS'
        ? (model.startsWith('iPad') ? 'iPad' : 'iPhone')
        : os;
    return (
      heuserApp: true,
      client: null,
      platform: os == null
          ? null
          : os == 'iOS'
          ? '$device · iOS ${release ?? ''}'.trim()
          : 'Android ${release ?? ''}'.trim(),
      kind: DeviceKind.phone,
    );
  }
  final browser = _browser(ua);
  final platform = _platform(ua);
  if (browser != null) {
    final mobile = RegExp(
      'iPhone|iPad|Android|Mobile',
      caseSensitive: false,
    ).hasMatch(ua);
    return (
      heuserApp: false,
      client: browser,
      platform: platform,
      kind: mobile ? DeviceKind.phone : DeviceKind.computer,
    );
  }
  final tool = RegExp(r'^([A-Za-z][\w.-]*)(?:/|$)').firstMatch(ua)?.group(1);
  return (
    heuserApp: false,
    client: tool,
    platform: platform,
    kind: DeviceKind.other,
  );
}

String? _browser(String ua) {
  if (ua.contains('Edg/')) return 'Edge';
  if (ua.contains('OPR/')) return 'Opera';
  if (ua.contains('Firefox/') || ua.contains('FxiOS/')) return 'Firefox';
  if (ua.contains('Chrome/') || ua.contains('CriOS/')) return 'Chrome';
  if (ua.contains('Safari/') && ua.contains('Version/')) return 'Safari';
  return null;
}

String? _platform(String ua) {
  if (ua.contains('iPhone')) return 'iPhone';
  if (ua.contains('iPad')) return 'iPad';
  if (ua.contains('Android')) return 'Android';
  if (ua.contains('Windows')) return 'Windows';
  if (ua.contains('Mac OS X') || ua.contains('Macintosh')) return 'Mac';
  if (ua.contains('CrOS')) return 'ChromeOS';
  if (ua.contains('Linux')) return 'Linux';
  return null;
}
