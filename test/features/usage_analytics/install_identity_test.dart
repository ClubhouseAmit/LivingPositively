import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/util/async/analytics_service.dart';
import 'package:mazilon/util/async/install_identity.dart';
import 'package:mixpanel_flutter/codec/mixpanel_message_codec.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/widget_test_scaffold.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(
    'mixpanel_flutter',
    StandardMethodCodec(MixpanelMessageCodec()),
  );
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final calls = <String>[];
  late bool sdkFails;

  void installedAt(DateTime time) => PackageInfo.setMockInitialValues(
    appName: 'Mazilon',
    packageName: 'mazilon',
    version: '1.0.0',
    buildNumber: '1',
    buildSignature: '',
    installTime: time,
  );

  /// Starts the app, sends one event and returns what Mixpanel was asked.
  Future<List<String>> start() async {
    calls.clear();
    final analytics = MixPanelService(identity: const InstallIdentity());
    await analytics.trackEvent('Session started');
    return [...calls];
  }

  setUp(() {
    registerTestServices();
    SharedPreferences.setMockInitialValues({});
    MixPanelService.debugProjectTokenOverride = 'synthetic-token';
    calls.clear();
    sdkFails = false;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      if (sdkFails) throw PlatformException(code: 'unavailable');
      return null;
    });
  });

  tearDown(() async {
    MixPanelService.debugProjectTokenOverride = null;
    messenger.setMockMethodCallHandler(channel, null);
    await GetIt.instance.reset();
  });

  test('stays the same on every start of one installation', () async {
    installedAt(DateTime(2026));
    expect(await start(), ['initialize', 'track']);
    expect(await start(), ['initialize', 'track']);
  });

  test('is new after a reinstall that restored a backup', () async {
    installedAt(DateTime(2026));
    await start();
    // The saved data came back, but the installation is another one.
    installedAt(DateTime(2026, 6));
    expect(await start(), ['initialize', 'reset', 'track']);
    expect(await start(), ['initialize', 'track']);
  });

  test('is new after a reset that the app was closed before', () async {
    installedAt(DateTime(2026));
    await start();
    sdkFails = true;
    await MixPanelService(identity: const InstallIdentity()).resetIdentity();
    sdkFails = false;
    expect(await start(), ['initialize', 'reset', 'track']);
    expect(await start(), ['initialize', 'track']);
  });

  test('is renewed once when the reset works at once', () async {
    installedAt(DateTime(2026));
    final analytics = MixPanelService(identity: const InstallIdentity());
    await analytics.init();
    await analytics.resetIdentity();
    expect(calls, ['initialize', 'reset']);
    expect(await start(), ['initialize', 'track']);
  });
}
