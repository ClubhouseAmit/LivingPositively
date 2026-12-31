import 'package:mazilon/util/async/global_enums.dart';

/// A main page whose visits are counted.
enum UsagePage {
  home('home'),
  personalPlan('personal_plan'),
  gratitudeJournal('gratitude_journal'),
  qualitiesList('qualities_list'),
  sos('sos'),
  about('about'),
  reminders('reminders'),
  feelGood('feel_good'),
  wellnessTools('wellness_tools'),
  moodTracker('mood_tracker'),
  breathing('breathing'),
  settings('settings');

  const UsagePage(this.id);

  /// Sent as the `page` property. Renaming one breaks comparison over time.
  final String id;

  /// The switch has no default, so a new main page must be added here.
  static UsagePage of(PagesCode page) => switch (page) {
    PagesCode.Home => home,
    PagesCode.FullPlan => personalPlan,
    PagesCode.GratitudeJournal => gratitudeJournal,
    PagesCode.QualitiesList => qualitiesList,
    PagesCode.EmergencyPhones => sos,
    PagesCode.About => about,
    PagesCode.NotificationPage => reminders,
    PagesCode.FeelGoodPage => feelGood,
    PagesCode.WellnessToolsPage => wellnessTools,
    PagesCode.MoodMedicinePage => moodTracker,
    PagesCode.BreathingPage => breathing,
  };
}
