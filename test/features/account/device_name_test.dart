import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/account/domain/device_name.dart';

import 'account_fixtures.dart';

void main() {
  test("this app's agents (captured from the simulator and emulator)", () {
    final ios = deviceNameOf(
      'HeuserApp/0.1.0 (1) iOS/26.5 (iPhone181) Dart/3.13',
    );
    expect(
      (ios.heuserApp, ios.platform, ios.kind),
      (true, 'iPhone · iOS 26.5', DeviceKind.phone),
    );
    final android = deviceNameOf(
      'HeuserApp/0.1.0-dev (1) Android/17 (sdk_gphone16k_arm64) Dart/3.13',
    );
    expect((android.heuserApp, android.platform), (true, 'Android 17'));
    expect(
      deviceNameOf('HeuserApp/1.0 (2) iOS/18.1 (iPad13,1) Dart/3.13').platform,
      'iPad · iOS 18.1',
    );
    expect(deviceNameOf('HeuserApp/1.0').platform, isNull);
  });

  test('browsers', () {
    final chrome = deviceNameOf(
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0 Safari/537.36',
    );
    expect(
      (chrome.client, chrome.platform, chrome.kind),
      ('Chrome', 'Windows', DeviceKind.computer),
    );
    final safari = deviceNameOf(
      'Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 '
      '(KHTML, like Gecko) Version/18.1 Mobile/15E148 Safari/604.1',
    );
    expect(
      (safari.client, safari.platform, safari.kind),
      ('Safari', 'iPhone', DeviceKind.phone),
    );
    expect(
      deviceNameOf('Mozilla/5.0 (Macintosh) Gecko/20100101 Firefox/133.0')
          .client,
      'Firefox',
    );
    expect(
      deviceNameOf('Mozilla/5.0 (X11; Linux) Chrome/1 Edg/131').client,
      'Edge',
    );
    expect(
      deviceNameOf('Mozilla/5.0 (X11; Linux) Chrome/1 OPR/100').client,
      'Opera',
    );
  });

  test('scripts and the unknown', () {
    expect(deviceNameOf('curl/8.7.1').client, 'curl');
    expect(deviceNameOf('Python-urllib/3.9').kind, DeviceKind.other);
    final blank = deviceNameOf('');
    expect((blank.client, blank.platform), (null, null));
  });

  test('every captured session gets a name', () {
    for (final s in sessionsFixture()) {
      final n = deviceNameOf(s.userAgent);
      expect(n.heuserApp || n.client != null, isTrue, reason: s.userAgent);
    }
  });
}
