import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/util/async/analytics_service.dart';
import 'package:mazilon/util/async/global_enums.dart';
import 'package:mazilon/main_menu_dialog.dart';
import 'package:mazilon/pages/about_page.dart';
import 'package:mazilon/pages/feel_good_page.dart';
import 'package:mazilon/pages/mood_medicine_page.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:mazilon/pages/breathing_page.dart';
import 'package:mazilon/features/remember_to_breathe/ui/breathing_view_model.dart';
import 'package:mazilon/pages/wellness_tools_page.dart';
import 'package:mazilon/pages/notification_page.dart';
import 'package:mazilon/features/personal_plan/ui/retrieveInformation.dart';
import 'package:mazilon/util/gender.dart';
import 'package:flutter/services.dart';
import 'package:mazilon/features/shell/ui/LP_extended_state.dart';
import 'package:mazilon/features/usage_analytics/data/usage_page.dart';
import 'package:mazilon/features/usage_analytics/data/usage_tracker.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';
import 'package:mazilon/features/notifications/data/fcm_service.dart';
import 'package:mazilon/pages/home_page.dart';
import 'package:mazilon/pages/journal_page.dart';
import 'package:mazilon/pages/phone_page.dart';
import 'package:mazilon/features/phone/data/sos_location_service.dart';
import 'package:mazilon/pages/positive_page.dart';
import 'package:mazilon/pages/my_plan_page.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:mazilon/util/appInformation.dart';
import 'package:mazilon/features/personal_plan/data/phone_models.dart';
import 'package:mazilon/features/home/ui/bottomNavigationItem.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:provider/provider.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// Creates a fresh, page-owned Mood Medicine view model.
///
/// Production composition resolves the registered GetIt factory. Tests and
/// lightweight Menu hosts can provide this seam without having to compose the
/// optional Mood Medicine feature first.
typedef MoodMedicineViewModelFactory = MoodMedicineViewModel Function();

/// Creates a model owned by one breathing page visit.
typedef BreathingViewModelFactory = BreathingViewModel Function();

class Menu extends StatefulWidget {
  final PhonePageData phonePageData;
  final bool hasFilled;
  final Function changeLocale;
  final MoodMedicineViewModelFactory? moodMedicineViewModelFactory;
  final BreathingViewModelFactory? breathingViewModelFactory;

  const Menu({
    super.key,
    required this.phonePageData,
    required this.hasFilled,
    required this.changeLocale,
    this.moodMedicineViewModelFactory,
    this.breathingViewModelFactory,
  });

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends LPExtendedState<Menu> {
  static const double _bottomNavigationCenterGap = 72.0;

  final AutoSizeGroup _bottomNavigationLabelGroup = AutoSizeGroup();

  PagesCode _current = PagesCode.Home;
  PagesCode get current => _current;

  /// Every way to change the page goes through here, so each visit is counted.
  set current(PagesCode page) {
    _current = page;
    usageTracker.showPage(UsagePage.of(page));
  }

  String version = "1.0.0";
  bool isFullScreen = false;
  late Widget currentScreen;
  int _homeSessionGeneration = 0;
  BreathingViewModel? _breathingModel;
  VoidCallback? _breathingListener;

  bool get _breathingAvailable =>
      widget.breathingViewModelFactory != null ||
      GetIt.instance.isRegistered<BreathingViewModel>();

  void _showBreathing() {
    if (!_breathingAvailable) return;
    _detachBreathing();
    final model =
        widget.breathingViewModelFactory?.call() ??
        GetIt.instance<BreathingViewModel>();
    _breathingModel = model;
    void listen() {
      if (!mounted ||
          !identical(_breathingModel, model) ||
          current != PagesCode.BreathingPage ||
          isFullScreen == model.requiresFullscreen) {
        return;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            identical(_breathingModel, model) &&
            current == PagesCode.BreathingPage &&
            isFullScreen != model.requiresFullscreen) {
          setState(() => isFullScreen = model.requiresFullscreen);
        }
      });
    }

    _breathingListener = listen;
    model.addListener(listen);
    setState(() {
      current = PagesCode.BreathingPage;
      isFullScreen = false;
      currentScreen = BreathingPage(key: ObjectKey(model), viewModel: model);
    });
  }

  void _detachBreathing({bool emergency = false}) {
    final model = _breathingModel;
    final listener = _breathingListener;
    _breathingModel = null;
    _breathingListener = null;
    if (model != null && listener != null) model.removeListener(listener);
    if (emergency) model?.departForEmergency();
  }

  @override
  void dispose() {
    _detachBreathing();
    super.dispose();
  }

  Future<void> markFirstLaunchCompleted() async {
    try {
      PersistentMemoryService service =
          GetIt.instance<PersistentMemoryService>();

      await service.setItem("enteredBefore", PersistentMemoryType.Bool, true);
    } catch (error, stackTrace) {
      debugPrint('Could not save first-launch preference: $error\n$stackTrace');
    }
  }

  Future<void> testingChange() async {
    try {
      PersistentMemoryService service =
          GetIt.instance<PersistentMemoryService>();

      await service.setItem(
        "disclaimerConfirmed",
        PersistentMemoryType.Bool,
        true,
      );
      var location = await service.getItem(
        "location",
        PersistentMemoryType.String,
      );

      if (location != null && location.toString().isNotEmpty) {
        debugPrint(location.toString());
      }
    } catch (error, stackTrace) {
      debugPrint('Could not save menu preferences: $error\n$stackTrace');
    }
  }

  void setFullScreen(bool fullScreen) {
    setState(() {
      isFullScreen = fullScreen;
    });
  }

  void changeCurrentIndex(BuildContext context, PagesCode index) {
    if (index == PagesCode.BreathingPage) {
      _showBreathing();
      return;
    }
    final appLocale = AppLocalizations.of(context)!;
    final userInformation = Provider.of<UserInformation>(
      context,
      listen: false,
    );
    AnalyticsService mixPanelService = GetIt.instance<AnalyticsService>();

    if (index == PagesCode.NotificationPage &&
        !FcmService.supportsReminderSettings()) {
      return;
    }

    final MoodMedicineViewModel? moodMedicineViewModel =
        index == PagesCode.MoodMedicinePage
        ? _createMoodMedicineViewModel()
        : null;
    if (index == PagesCode.MoodMedicinePage && moodMedicineViewModel == null) {
      return;
    }

    _detachBreathing(emergency: index == PagesCode.EmergencyPhones);
    setState(() {
      current = index;
      isFullScreen = false;

      if (index == PagesCode.FullPlan) {
        mixPanelService.trackEvent("Viewed full Personal Plan");
        currentScreen = MyPlanPageFull(
          phonePageData: widget.phonePageData,
          hasFilled: widget.hasFilled,
          changeLocale: widget.changeLocale,
        );
      } else if (index == PagesCode.QualitiesList) {
        mixPanelService.trackEvent("Viewed full Qualities List");
        currentScreen = Positive();
      } else if (index == PagesCode.GratitudeJournal) {
        mixPanelService.trackEvent("Viewed full Gratitude Journal");
        currentScreen = Journal(
          fullSuggestionList: retrieveThanksList(
            appLocale,
            Gender.of(userInformation).listKey,
          ),
        );
      } else if (index == PagesCode.EmergencyPhones) {
        currentScreen = PhonePage(
          phonePageData: widget.phonePageData,
          sosLocationService: GetIt.instance<SosLocationService>(),
        );
      } else if (index == PagesCode.About) {
        currentScreen = About(version: version);
      } else if (index == PagesCode.NotificationPage) {
        currentScreen = NotificationPage();
      } else if (index == PagesCode.FeelGoodPage) {
        currentScreen = FeelGood();
      } else if (index == PagesCode.MoodMedicinePage) {
        mixPanelService.trackEvent("Viewed Mood Medicine Insights");
        currentScreen = MoodMedicinePage(viewModel: moodMedicineViewModel!);
      }
    });
  }

  Future<void> getVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (!mounted) return;
    setState(() {
      version = packageInfo.version;
      if (current == PagesCode.About) {
        currentScreen = About(version: version);
      }
    });
  }

  Map<String, List<String>> _filterVideoByLocal(
    Map<String, List<String>> videos,
  ) {
    var localizedVideos = {
      'videoId': <String>[],
      'videoHeadline': <String>[],
      'videoDescription': <String>[],
      'videoTranscript': <String>[],
      'videoLocale': <String>[],
    };

    for (var i = 0; i < videos["videoLocale"]!.length; i++) {
      var video = videos["videoLocale"]![i];
      if (video == Localizations.localeOf(context).languageCode) {
        localizedVideos['videoId']?.add(videos["videoId"]![i]);
        localizedVideos['videoHeadline']?.add(videos["videoHeadline"]![i]);
        localizedVideos['videoDescription']?.add(
          videos["videoDescription"]![i],
        );
        localizedVideos['videoTranscript']?.add(
          i < (videos["videoTranscript"]?.length ?? 0)
              ? videos["videoTranscript"]![i]
              : '',
        );
        localizedVideos['videoLocale']?.add(videos["videoLocale"]![i]);
      }
    }

    return localizedVideos;
  }

  Widget _buildHomeScreen() {
    _homeSessionGeneration++;
    return Home(
      phonePageData: widget.phonePageData,
      changeCurrentIndex: changeCurrentIndex,
      changeLocale: widget.changeLocale,
      openMainMenu: _showMainMenu,
      openMoodMedicineCheckIn: _showMoodMedicineCheckIn,
      openBreathing: _breathingAvailable ? _showBreathing : null,
      moodMedicineAvailable: _moodMedicineAvailable,
    );
  }

  bool get _moodMedicineAvailable {
    return widget.moodMedicineViewModelFactory != null ||
        GetIt.instance.isRegistered<MoodMedicineViewModel>();
  }

  void _showMoodMedicineCheckIn() {
    final MoodMedicineViewModel? viewModel = _createMoodMedicineViewModel();
    if (viewModel == null) {
      return;
    }
    _detachBreathing();
    setState(() {
      current = PagesCode.MoodMedicinePage;
      currentScreen = MoodMedicinePage(
        viewModel: viewModel,
        initialView: MoodMedicineInitialView.checkIn,
      );
    });
  }

  Future<void> _openMoodMedicineDailyPromptIfNeeded(
    int homeSessionGeneration,
  ) async {
    final MoodMedicineViewModel? viewModel = _createMoodMedicineViewModel();
    if (viewModel == null) {
      return;
    }
    await viewModel.load();
    if (!mounted ||
        current != PagesCode.Home ||
        homeSessionGeneration != _homeSessionGeneration) {
      viewModel.dispose();
      return;
    }
    if (viewModel.shouldPromptFor(DateTime.now())) {
      setState(() {
        current = PagesCode.MoodMedicinePage;
        currentScreen = MoodMedicinePage(
          viewModel: viewModel,
          initialView: MoodMedicineInitialView.checkIn,
        );
      });
    } else {
      // A recovery state must not open a check-in or write over unreadable
      // history. The explicit Mood Medicine entry still exposes recovery UI.
      viewModel.dispose();
    }
  }

  MoodMedicineViewModel? _createMoodMedicineViewModel() {
    final MoodMedicineViewModelFactory? factory =
        widget.moodMedicineViewModelFactory;
    if (factory != null) {
      return factory();
    }
    final GetIt locator = GetIt.instance;
    if (!locator.isRegistered<MoodMedicineViewModel>()) {
      return null;
    }
    return locator<MoodMedicineViewModel>();
  }

  void _showWellnessTools(AppInformation appInfoProvider) {
    _detachBreathing();
    setState(() {
      currentScreen = WellnessTools(
        isFullScreen: isFullScreen,
        videoData: _filterVideoByLocal(appInfoProvider.wellnessVideos),
        setBool: setFullScreen,
      );
      current = PagesCode.WellnessToolsPage;
    });
  }

  void _showMainMenu(BuildContext anchorContext) {
    final userInformation = Provider.of<UserInformation>(
      context,
      listen: false,
    );
    showMainMenuDialog(
      context: context,
      anchorContext: anchorContext,
      appLocale: appLocale,
      userInformation: userInformation,
      phonePageData: widget.phonePageData,
      changeLocale: widget.changeLocale,
      isWeb: kIsWeb,
      onAboutPressed: () {
        _detachBreathing();
        setState(() {
          currentScreen = About(version: version);
          current = PagesCode.About;
        });
      },
      onNotificationsPressed: () {
        if (!FcmService.supportsReminderSettings()) {
          return;
        }
        _detachBreathing();
        setState(() {
          currentScreen = NotificationPage();
          current = PagesCode.NotificationPage;
        });
      },
      onMoodMedicinePressed: _showMoodMedicineCheckIn,
      onBreathingPressed: _breathingAvailable ? _showBreathing : null,
    );
  }

  Widget _bottomNavigationButton({
    required Key key,
    required VoidCallback onPressed,
    required bool selected,
    required Widget Function(Color color) iconBuilder,
    required String label,
  }) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        key: key,
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: ExcludeSemantics(
          child: bottomNavigationItem(
            selected,
            iconBuilder,
            label,
            textGroup: _bottomNavigationLabelGroup,
          ),
        ),
      ),
    );
  }

  Widget Function(Color) _bottomNavigationSvgIcon(String assetPath) =>
      (color) => SvgPicture.asset(
        assetPath,
        width: 24,
        height: 24,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );

  @override
  void initState() {
    super.initState();
    unawaited(markFirstLaunchCompleted());
    unawaited(getVersion());
    usageTracker.startAt(UsagePage.home);
    currentScreen = _buildHomeScreen();
    final int initialHomeSessionGeneration = _homeSessionGeneration;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        _openMoodMedicineDailyPromptIfNeeded(initialHomeSessionGeneration),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    AnalyticsService mixPanelService = GetIt.instance<AnalyticsService>();
    final userInformation = Provider.of<UserInformation>(context);
    final appInfoProvider = Provider.of<AppInformation>(context);
    final gender = userInformation.gender;
    unawaited(testingChange());

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) {
          return;
        } else {
          if (current == PagesCode.BreathingPage &&
              _breathingModel?.handleBack() == false) {
            return;
          }
          _detachBreathing();
          if (current == PagesCode.Home) {
            SystemChannels.platform.invokeMethod('SystemNavigator.pop');
          }
          setState(() {
            current = PagesCode.Home;
            currentScreen = _buildHomeScreen();
            isFullScreen = false;
          });
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: currentScreen,
        ),
        // SOS FAB is always visible — ADR-005 §A.2: emergency access must be
        // reachable in every app state, including fullscreen video playback.
        floatingActionButton: SizedBox(
          width: 64,
          height: 64,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            elevation: 6,
            backgroundColor: isFullScreen
                ? const Color(0xCC0F2851)
                : const Color(0xFF0F2851),
            tooltip: appLocale.sosTooltip,
            child: isFullScreen
                ? const Icon(Icons.phone)
                : Center(
                    child: Transform.translate(
                      offset: const Offset(0, 5),
                      child: SvgPicture.asset(
                        'assets/images/sos_icon.svg',
                        width: 40,
                        fit: BoxFit.contain,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
            onPressed: () {
              _detachBreathing(emergency: true);
              setState(() {
                currentScreen = PhonePage(
                  phonePageData: widget.phonePageData,
                  sosLocationService: GetIt.instance<SosLocationService>(),
                );
                current = PagesCode.EmergencyPhones;
                isFullScreen = false;
              });
            },
          ),
        ),
        floatingActionButtonLocation: isFullScreen
            ? FloatingActionButtonLocation.endFloat
            : FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: isFullScreen
            ? null
            : BottomAppBar(
                elevation: 0,
                padding: const EdgeInsets.fromLTRB(8, 30, 8, 4),
                shape: const AutomaticNotchedShape(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(34),
                    ),
                  ),
                  CircleBorder(),
                ),
                notchMargin: 10,
                child: Row(
                  children: [
                    Expanded(
                      child: _bottomNavigationButton(
                        key: const Key('bottomNavHome'),
                        onPressed: () {
                          _detachBreathing();
                          setState(() {
                            currentScreen = _buildHomeScreen();
                            current = PagesCode.Home;
                          });
                        },
                        selected: current == PagesCode.Home,
                        iconBuilder: _bottomNavigationSvgIcon(
                          'assets/images/home_icons.svg',
                        ),
                        label: appLocale.home(gender),
                      ),
                    ),
                    Expanded(
                      child: _bottomNavigationButton(
                        key: const Key('bottomNavMyPlan'),
                        onPressed: () {
                          _detachBreathing();
                          setState(() {
                            currentScreen = MyPlanPageFull(
                              phonePageData: widget.phonePageData,
                              hasFilled: widget.hasFilled,
                              changeLocale: widget.changeLocale,
                            );
                            current = PagesCode.FullPlan;
                          });
                        },
                        selected: current == PagesCode.FullPlan,
                        iconBuilder: _bottomNavigationSvgIcon(
                          'assets/images/task_icon.svg',
                        ),
                        label: appLocale.personalPlanPageMyPlan(gender),
                      ),
                    ),
                    const SizedBox(width: _bottomNavigationCenterGap),
                    Expanded(
                      child: _bottomNavigationButton(
                        key: const Key('bottomNavFeelGood'),
                        onPressed: () {
                          _detachBreathing();
                          setState(() {
                            mixPanelService.trackEvent("Viewed Feel Good Page");
                            currentScreen = FeelGood();
                            current = PagesCode.FeelGoodPage;
                          });
                        },
                        selected: current == PagesCode.FeelGoodPage,
                        iconBuilder: _bottomNavigationSvgIcon(
                          'assets/images/yin_yang_icon.svg',
                        ),
                        label: appLocale.homePageFeelGood(gender),
                      ),
                    ),

                    Expanded(
                      child: _bottomNavigationButton(
                        key: const Key('bottomNavSupportTools'),
                        onPressed: () {
                          _showWellnessTools(appInfoProvider);
                        },
                        selected: current == PagesCode.WellnessToolsPage,
                        iconBuilder: (color) => Icon(
                          Icons.local_florist_outlined,
                          color: color,
                          size: 24,
                        ),
                        label: appLocale.homePageWellnessTools(gender),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
