// The intro video in About, alone and inside the real Menu (issue 476).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/intro_video/data/intro_video_models.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_player.dart';
import 'package:mazilon/features/intro_video/ui/widgets/intro_video_replay.dart';
import 'package:mazilon/features/intro_video/ui/widgets/intro_video_thumbnail.dart';
import 'package:mazilon/features/personal_plan/data/phone_models.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/menu.dart';
import 'package:mazilon/pages/about_page.dart';
import 'package:mazilon/pages/home_page.dart';
import 'package:mazilon/util/appInformation.dart';
import 'package:mazilon/util/async/global_enums.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../helpers/fake_intro_video_player.dart';
import '../helpers/widget_test_scaffold.dart';
import '../MenuTest/test_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late TestServiceLocators services;
  late List<FakeIntroVideoPlayer> players;

  setUp(() async {
    await GetIt.instance.reset();
    services = registerTestServices();
    players = registerFakeIntroVideoPlayers();
  });
  tearDown(resetTestServices);

  List<String> events() => [
    for (final event in services.analytics.events)
      if (event.key.startsWith('Intro Video')) event.key,
  ];

  Future<void> openVideo(WidgetTester tester) async {
    await tester.tap(find.byType(IntroVideoThumbnail));
    await tester.pump();
  }

  for (final (language, still, id) in [
    ('he', 'he', 'jAlcO3xol0c'),
    ('en', 'en', 'DudnTRCNONQ'),
    ('ar', 'en', 'DudnTRCNONQ'),
  ]) {
    testWidgets('$language: a bundled still first, YouTube after the tap', (
      tester,
    ) async {
      await pumpWithProviders(
        tester,
        // The switch only concerns onboarding.
        const About(
          version: '1',
          introVideo: IntroVideoConfig(onboardingEnabled: false),
        ),
        locale: Locale(language),
      );
      final image = tester.widget<Image>(
        find.descendant(
          of: find.byType(IntroVideoThumbnail),
          matching: find.byType(Image),
        ),
      );
      expect(
        (image.image as AssetImage).assetName,
        'assets/images/intro_video_$still.jpg',
      );
      final size = tester.getSize(find.byType(IntroVideoThumbnail));
      expect(size.width / size.height, closeTo(9 / 16, 0.001));
      expect(players, isEmpty);

      await openVideo(tester);
      expect(players.single.videoId, id);
      expect(players.single.muted, isFalse);
    });

    testWidgets('$language: the privacy text mentions YouTube', (tester) async {
      final strings = await AppLocalizations.delegate.load(Locale(language));
      expect(strings.informationCollectionDisclaimer, contains('YouTube'));
      expect(strings.informationCollectionDisclaimer, contains('IP'));
    });
  }

  testWidgets('failure offers Retry, then Close returns to About', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpWithProviders(tester, const About(version: '1'));
    await openVideo(tester);
    players.single.send(IntroVideoSignal.failed);
    await tester.pump();
    expect(find.textContaining('can’t be played right now'), findsOneWidget);
    expect(events(), isEmpty);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(players, hasLength(2));
    expect(players.first.closed, isTrue);
    expect(find.textContaining('can’t be played right now'), findsNothing);
    players.last.send(IntroVideoSignal.playing);
    await tester.pump();
    expect(events(), ['Intro Video Started']);

    players.last.send(IntroVideoSignal.failed);
    await tester.pump();
    await tester.tap(find.text('Close'));
    await tester.pump();
    expect(find.byType(IntroVideoThumbnail), findsOneWidget);
    expect(events(), ['Intro Video Started', 'Intro Video Skipped']);
    semantics.dispose();
  });

  testWidgets('Retry after playback broke ends the started viewing', (
    tester,
  ) async {
    await pumpWithProviders(tester, const About(version: '1'));
    await openVideo(tester);
    players.last
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.failed);
    await tester.pump();
    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(events(), ['Intro Video Started', 'Intro Video Skipped']);

    players.last.send(IntroVideoSignal.failed);
    await tester.pump();
    await tester.tap(find.text('Close'));
    await tester.pump();
    expect(events(), hasLength(2));
  });

  testWidgets('Close midway sends the position; the end closes by itself', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpWithProviders(tester, const About(version: '1'));
    await openVideo(tester);
    players.last
      ..send(IntroVideoSignal.playing)
      ..position = const Duration(seconds: 9);
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Close'));
    await tester.pump();
    expect(find.byType(IntroVideoThumbnail), findsOneWidget);
    expect(services.analytics.events.last.value, {
      'placement': 'about',
      'playback_position_seconds': 9,
    });

    services.analytics.events.clear();
    await openVideo(tester);
    players.last
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.ended);
    await tester.pump();
    expect(find.byType(IntroVideoThumbnail), findsOneWidget);
    expect(events(), ['Intro Video Started', 'Intro Video Completed']);
    semantics.dispose();
  });

  group('inside Menu', () {
    Future<void> openAboutVideo(WidgetTester tester) async {
      PackageInfo.setMockInitialValues(
        appName: 'Mazilon',
        packageName: 'mazilon',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: '',
      );
      final app = AppInformation();
      getData(app);
      app.introVideo = const IntroVideoConfig(defaultVideoId: 'englishVide');
      final phones = PhonePageData(
        key: 'phonePageData',
        header: '',
        subTitle: '',
        midTitle: '',
        phoneNameTitle: '',
        phoneNumberTitle: '',
        phoneNames: [],
        phoneNumbers: [],
        savedPhoneNames: [],
        savedPhoneNumbers: [],
        phoneDescription: [],
      );
      await pumpWithProviders(
        tester,
        ChangeNotifierProvider<PhonePageData>.value(
          value: phones,
          child: Menu(
            phonePageData: phones,
            changeLocale: (_) {},
            hasFilled: false,
          ),
        ),
        userInformation: UserInformation()
          ..gender = 'male'
          ..localeName = 'en',
        appInformation: app,
      );
      await tester.pumpAndSettle();
      final home = tester.widget<Home>(find.byType(Home));
      home.changeCurrentIndex(
        tester.element(find.byType(Home)),
        PagesCode.About,
      );
      await tester.pumpAndSettle();
      await openVideo(tester);
      players.last
        ..send(IntroVideoSignal.playing)
        ..position = const Duration(seconds: 4);
      await tester.pump();
    }

    testWidgets('Back stops the video and returns to About, not Home', (
      tester,
    ) async {
      await openAboutVideo(tester);
      expect(players.single.videoId, 'englishVide');
      expect(find.byType(BottomAppBar), findsNothing);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(players.single.closed, isTrue);
      expect(find.byType(IntroVideoThumbnail), findsOneWidget);
      expect(find.byType(BottomAppBar), findsOneWidget);
      expect(find.byType(Home), findsNothing);
      expect(events(), ['Intro Video Started', 'Intro Video Skipped']);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(Home), findsOneWidget);
    });

    testWidgets('SOS stays on top, stops the video and opens its page', (
      tester,
    ) async {
      await openAboutVideo(tester);
      final sos = find.byType(FloatingActionButton);
      expect(sos.hitTestable(), findsOneWidget);

      await tester.tap(sos);
      await tester.pumpAndSettle();
      expect(players.single.closed, isTrue);
      expect(find.byType(IntroVideoReplay), findsNothing);
      expect(find.byType(About), findsNothing);
      expect(find.byType(BottomAppBar), findsOneWidget);
      expect(events(), ['Intro Video Started', 'Intro Video Skipped']);
      expect(services.analytics.events.last.value, {
        'placement': 'about',
        'playback_position_seconds': 4,
      });
    });
  });
}
