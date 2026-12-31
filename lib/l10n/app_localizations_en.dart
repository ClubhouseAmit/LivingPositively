// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'English';

  @override
  String get textDirection => 'ltr';

  @override
  String pageHomeWelcomeGender(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Hi man!',
        'female': 'Hi woman!',
        'other': 'Hi there!',
      },
    );
    return '$_temp0';
  }

  @override
  String greetings(Object username) {
    return 'Welcome, $username';
  }

  @override
  String otherSuggestions(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'other suggestions',
        'female': 'other suggestions',
        'other': 'other suggestions',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionRestartGreeting(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Welcome to Living Positively',
        'female': 'Welcome to Living Positively',
        'other': 'Welcome to Living Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormPageTemplateAdd(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Add',
        'female': 'Add',
        'other': 'Add',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormPageTemplateAddOwn(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Add your own',
        'female': 'Add your own',
        'other': 'Add your own',
      },
    );
    return '$_temp0';
  }

  @override
  String addThanksFormThank(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thanks',
        'female': 'Thanks',
        'other': 'Thanks',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormEdit(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Edit',
        'female': 'Edit',
        'other': 'Edit',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Login to Living Positively',
        'female': 'Login to Living Positively',
        'other': 'Login to Living Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Login',
        'female': 'Login',
        'other': 'Login',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginGoogleButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Login using Google',
        'female': 'Login using Google',
        'other': 'Login using Google',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginNoAccount(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Don\'t have an account yet?',
        'female': 'Don\'t have an account yet?',
        'other': 'Don\'t have an account yet?',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginToSignup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Signup',
        'female': 'Signup',
        'other': 'Signup',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Skip Signup',
        'female': 'Skip Signup',
        'other': 'Skip Signup',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Signup to Living Positively',
        'female': 'Signup to Living Positively',
        'other': 'Signup to Living Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Signup',
        'female': 'Signup',
        'other': 'Signup',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpExists(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Already have an account?',
        'female': 'Already have an account?',
        'other': 'Already have an account?',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpToLogin(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Login',
        'female': 'Login',
        'other': 'Login',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageMyPlan(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'My Plan',
        'female': 'My Plan',
        'other': 'My Plan',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageAllPlan(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To see My Plan',
        'female': 'To see My Plan',
        'other': 'To see My Plan',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'My Personal Plan',
        'female': 'My Personal Plan',
        'other': 'My Personal Plan',
      },
    );
    return '$_temp0';
  }

  @override
  String get personalPlanPdfTitle => 'My Personal Plan';

  @override
  String personalPlanPdfTitleWithName(String username) {
    return '$username\'s Personal Plan';
  }

  @override
  String personalPlanPageStartedDownload(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Started downloading',
        'female': 'Started downloading',
        'other': 'Started downloading',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageFinishDownload(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Your plan was saved to \"Downloads\"',
        'female': 'Your plan was saved to \"Downloads\"',
        'other': 'Your plan was saved to \"Downloads\"',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageFinish(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Finish',
        'female': 'Finish',
        'other': 'Finish',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageHasFilled(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To update the plan',
        'female': 'To update the plan',
        'other': 'To update the plan',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageDidNotFill(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To fill the plan',
        'female': 'To fill the plan',
        'other': 'To fill the plan',
      },
    );
    return '$_temp0';
  }

  @override
  String get personalPlanInfoTooltip => 'About this Personal Plan';

  @override
  String get personalPlanInfoTitle => 'Your Personal Plan';

  @override
  String get personalPlanInfoVideo => 'Watch video';

  @override
  String get personalPlanInfoReadText => 'Read text';

  @override
  String get personalPlanInfoClose => 'Close';

  @override
  String get personalPlanInfoIntro =>
      'A personalized action plan and safety net for early detection and prevention of crisis moments, based on your natural strengths and those of your environment.';

  @override
  String get personalPlanInfoExplanation =>
      'The plan combines insights from experts with lived experience, alongside tools proven in research and in the field (SPI and RPP). Its goal is to help develop awareness of personal warning signs indicating the onset or worsening of a crisis, allowing action to be taken before danger arises. With the plan, you can:';

  @override
  String get personalPlanInfoBulletTriggers =>
      'Identify triggers and warning signs in advance.';

  @override
  String get personalPlanInfoBulletSelfSoothing =>
      'Choose simple tools for self-soothing.';

  @override
  String get personalPlanInfoBulletSupportCircle =>
      'Create a support circle of close people.';

  @override
  String get personalPlanInfoRecommendation =>
      'Our recommendation: It is highly recommended to fill out the plan now, from a place of calm, and easily share it with a loved one - so you always feel embraced and prepared. You can fill out the plan independently or with shared help, and it\'s recommended to update it occasionally, and of course share it with whoever is appropriate.';

  @override
  String get personalPlanInfoFurtherReading =>
      '📖 For further reading on the models the plan is based on:';

  @override
  String get personalPlanInfoSpi => 'SPI Model (Safety Plan Intervention):';

  @override
  String get personalPlanInfoRpp => 'RPP Model (Relapse Prevention Plan):';

  @override
  String homePagePersonalPlanMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'My Plan',
        'female': 'My Plan',
        'other': 'My Plan',
      },
    );
    return '$_temp0';
  }

  @override
  String homePagePersonalPlanSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Things that will make me feel better now',
        'female': 'Things that will make me feel better now',
        'other': 'Things that will make me feel better now',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageTraitsMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Qualities List',
        'female': 'Qualities List',
        'other': 'Qualities List',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageTraitsSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What I\'m good at, recommended to read once a day',
        'female': 'What I\'m good at, recommended to read once a day',
        'other': 'What I\'m good at, recommended to read once a day',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThanksMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Gratitude Journal',
        'female': 'Gratitude Journal',
        'other': 'Gratitude Journal',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThanksSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What I\'m thankful for',
        'female': 'What I\'m thankful for',
        'other': 'What I\'m thankful for',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThankyouPopup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'This is how to strengthen your positive happiness muscle.\nThe recommendation is to be thankful for at least 5 things every day.\nKeep up the good work, and we’ll meet again tomorrow.',
        'female': 'This is how to strengthen your positive happiness muscle.\nThe recommendation is to be thankful for at least 5 things every day.\nKeep up the good work, and we’ll meet again tomorrow.',
        'other': 'This is how to strengthen your positive happiness muscle.\nThe recommendation is to be thankful for at least 5 things every day.\nKeep up the good work, and we’ll meet again tomorrow.',
      },
    );
    return '$_temp0';
  }

  @override
  String homePagePositiveTraitPopup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Check out your list of virtues everyday.\nFeel free to add more, don’t be shy - add more with a full heart.',
        'female': 'Check out your list of virtues everyday.\nFeel free to add more, don’t be shy - add more with a full heart.',
        'other': 'Check out your list of virtues everyday.\nFeel free to add more, don’t be shy - add more with a full heart.',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageGreetings(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'It\'s good to have you back :)',
        'female': 'It\'s good to have you back :)',
        'other': 'It\'s good to have you back :)',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageAbout(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'About',
        'female': 'About',
        'other': 'About',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageWellnessTools(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Wellness',
        'female': 'Wellness',
        'other': 'Wellness',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageFeelGood(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Feel Good',
        'female': 'Feel Good',
        'other': 'Feel Good',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageSync(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Sync Accounts',
        'female': 'Sync Accounts',
        'other': 'Sync Accounts',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageBack(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Close',
        'female': 'Close',
        'other': 'Close',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Great!',
        'female': 'Great!',
        'other': 'Great!',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'You\'ve created a guide that will help you during moments of crisis!\nLet\'s explore more tools for self-help and mental resilience',
        'female': 'You\'ve created a guide that will help you during moments of crisis!\nLet\'s explore more tools for self-help and mental resilience',
        'other': 'You\'ve created a guide that will help you during moments of crisis!\nLet\'s explore more tools for self-help and mental resilience',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Now you can share your plan with the people close to you, or download it to your phone',
        'female': 'Now you can share your plan with the people close to you, or download it to your phone',
        'other': 'Now you can share your plan with the people close to you, or download it to your phone',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageFinishButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m Done!',
        'female': 'I\'m Done!',
        'other': 'I\'m Done!',
      },
    );
    return '$_temp0';
  }

  @override
  String get sharePageAddCustomCategory => '+ Add a custom category';

  @override
  String get sharePageCustomCategoryTitle => 'Category Title';

  @override
  String get sharePageCustomCategoryDescription => 'Description';

  @override
  String get sharePageSaveCustomCategory => 'Add category';

  @override
  String get customCategoryDeleteConfirmation => 'Delete this custom category?';

  @override
  String get builtInCategoryDeleteConfirmation => 'Clear this plan section?';

  @override
  String get customCategoryOptionEmpoweringQuotes =>
      'Empowering quotes important to remember';

  @override
  String get customCategoryOptionPastEvents => 'Past events to remember';

  @override
  String get customCategoryOptionAboutMe =>
      'Things about me important to remember';

  @override
  String get customCategoryOptionCustomInput => 'Custom Input...';

  @override
  String sharePageShareTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'How would you like to share your plan?',
        'female': 'How would you like to share your plan?',
        'other': 'How would you like to share your plan?',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageEmergencySendButtonText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Emergency',
        'female': 'Emergency',
        'other': 'Emergency',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageRoutineSendButtonText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Routine',
        'female': 'Routine',
        'other': 'Routine',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Update Settings',
        'female': 'Update Settings',
        'other': 'Update Settings',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'User Settings',
        'female': 'User Settings',
        'other': 'User Settings',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsReset(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Reset Data',
        'female': 'Reset Data',
        'other': 'Reset Data',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What should we call you?(feel free to use a nickname)',
        'female': 'What should we call you?(feel free to use a nickname)',
        'other': 'What should we call you?(feel free to use a nickname)',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsGender(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'How would you prefer to be called?',
        'female': 'How would you prefer to be called?',
        'other': 'How would you prefer to be called?',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsAge(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What is your age?',
        'female': 'What is your age?',
        'other': 'What is your age?',
      },
    );
    return '$_temp0';
  }

  @override
  String settings(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Settings',
        'female': 'Settings',
        'other': 'Settings',
      },
    );
    return '$_temp0';
  }

  @override
  String get darkModeSettingsTitle => 'Dark Mode';

  @override
  String get darkModeAlwaysLight => 'Always Light';

  @override
  String get darkModeAlwaysDark => 'Always Dark';

  @override
  String get darkModeSleepPromoting => 'Scheduled';

  @override
  String get darkModeStartTime => 'Start time';

  @override
  String get darkModeEndTime => 'End time';

  @override
  String get onboardingAppearanceTitle => 'Choose your appearance';

  @override
  String get onboardingAppearanceSubtitle =>
      'Choose what feels most comfortable. You can change this later in Settings.';

  @override
  String introductionFormFirstPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What keeps me safe?',
        'female': 'What keeps me safe?',
        'other': 'What keeps me safe?',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSubTitle1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Living Positively - for happiness, increasing resilience, and improving quality of life',
        'female': 'Living Positively - for happiness, increasing resilience, and improving quality of life',
        'other': 'Living Positively - for happiness, increasing resilience, and improving quality of life',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSubTitle2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male':
            'Excellent tools for self-help and developing mental resilience.',
        'female':
            'Excellent tools for self-help and developing mental resilience.',
        'other':
            'Excellent tools for self-help and developing mental resilience.',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Skip',
        'female': 'Skip',
        'other': 'Skip',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Skip the Questionnaire',
        'female': 'Skip the Questionnaire',
        'other': 'Skip the Questionnaire',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageFillLater(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Fill Later',
        'female': 'Fill Later',
        'other': 'Fill Later',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'My Personal Plan',
        'female': 'My Personal Plan',
        'other': 'My Personal Plan',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSubTitle1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'You\'re invited to create a personal plan that offers support during overwhelming moments, for both you and those around you.',
        'female': 'You\'re invited to create a personal plan that offers support during overwhelming moments, for both you and those around you.',
        'other': 'You\'re invited to create a personal plan that offers support during overwhelming moments, for both you and those around you.',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSubTitle2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'It\'s recommended to spend a few minutes now to better handle future crises.',
        'female': 'It\'s recommended to spend a few minutes now to better handle future crises.',
        'other': 'It\'s recommended to spend a few minutes now to better handle future crises.',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormSecondPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Let\'s get to know you!',
        'female': 'Let\'s get to know you!',
        'other': 'Let\'s get to know you!',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormSecondPageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Hi! So good you’re here!\nWe want to get to know you better so we can support you.',
        'female': 'Hi! So good you’re here!\nWe want to get to know you better so we can support you.',
        'other': 'Hi! So good you’re here!\nWe want to get to know you better so we can support you.',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Reminders of common triggers and escalation factors',
        'female': 'Reminders of common triggers and escalation factors',
        'other': 'Reminders of common triggers and escalation factors',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male':
            'Factors and events that have been challenging for me in the past',
        'female':
            'Factors and events that have been challenging for me in the past',
        'other':
            'Factors and events that have been challenging for me in the past',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'No idea? Here are some suggestions',
        'female': 'No idea? Here are some suggestions',
        'other': 'No idea? Here are some suggestions',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Click to add options that suit your personal plan',
        'female': 'Click to add options that suit your personal plan',
        'other': 'Click to add options that suit your personal plan',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Symptoms and warning signs',
        'female': 'Symptoms and warning signs',
        'other': 'Symptoms and warning signs',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Reminders of things that have appeared personally for me in the past',
        'female': 'Reminders of things that have appeared personally for me in the past',
        'other': 'Reminders of things that have appeared personally for me in the past',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'No idea? Here are some suggestions',
        'female': 'No idea? Here are some suggestions',
        'other': 'No idea? Here are some suggestions',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Click to add options to suit your personal plan',
        'female': 'Click to add options to suit your personal plan',
        'other': 'Click to add options to suit your personal plan',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What to do to help myself balance and maintain a healthy lifestyle (Wellness Tools) - Personal medications',
        'female': 'What to do to help myself balance and maintain a healthy lifestyle (Wellness Tools) - Personal medications',
        'other': 'What to do to help myself balance and maintain a healthy lifestyle (Wellness Tools) - Personal medications',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What helps me improve my mood, relax and feel less stressed?\nMethods for preventative maintenance, and even increase dosages - in emergency situations.',
        'female': 'What helps me improve my mood, relax and feel less stressed?\nMethods for preventative maintenance, and even increase dosages - in emergency situations.',
        'other': 'What helps me improve my mood, relax and feel less stressed?\nMethods for preventative maintenance, and even increase dosages - in emergency situations.',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'No idea? Here are some suggestions',
        'female': 'No idea? Here are some suggestions',
        'other': 'No idea? Here are some suggestions',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Click to add options to suit your personal plan',
        'female': 'Click to add options to suit your personal plan',
        'other': 'Click to add options to suit your personal plan',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Support and help from the environment when I experience early warning signs, how I would like to be helped',
        'female': 'Support and help from the environment when I experience early warning signs, how I would like to be helped',
        'other': 'Support and help from the environment when I experience early warning signs, how I would like to be helped',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Ways my surroundings can help me cope',
        'female': 'Ways my surroundings can help me cope',
        'other': 'Ways my surroundings can help me cope',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'No idea? Here are some suggestions',
        'female': 'No idea? Here are some suggestions',
        'other': 'No idea? Here are some suggestions',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Click to add options to suit your personal plan',
        'female': 'Click to add options to suit your personal plan',
        'other': 'Click to add options to suit your personal plan',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male':
            'What will help me make the situation and environment safer for me',
        'female':
            'What will help me make the situation and environment safer for me',
        'other':
            'What will help me make the situation and environment safer for me',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Steps I can take to make my situation and environment safer',
        'female': 'Steps I can take to make my situation and environment safer',
        'other': 'Steps I can take to make my situation and environment safer',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Dreams, Aspirations, and Goals',
        'female': 'Dreams, Aspirations, and Goals',
        'other': 'Dreams, Aspirations, and Goals',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Dreams and goals I want to pursue',
        'female': 'Dreams and goals I want to pursue',
        'other': 'Dreams and goals I want to pursue',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsAddOwn(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Add my own personal dream or goal...',
        'female': 'Add my own personal dream or goal...',
        'other': 'Add my own personal dream or goal...',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Write and publish a book',
        'female': 'Write and publish a book',
        'other': 'Write and publish a book',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Learn a new language',
        'female': 'Learn a new language',
        'other': 'Learn a new language',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Fly in a hot-air balloon',
        'female': 'Fly in a hot-air balloon',
        'other': 'Fly in a hot-air balloon',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Run a marathon or half marathon',
        'female': 'Run a marathon or half marathon',
        'other': 'Run a marathon or half marathon',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Run 5 kilometers',
        'female': 'Run 5 kilometers',
        'other': 'Run 5 kilometers',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Start my own business',
        'female': 'Start my own business',
        'other': 'Start my own business',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Learn to play a musical instrument',
        'female': 'Learn to play a musical instrument',
        'other': 'Learn to play a musical instrument',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Volunteer regularly for a cause that matters to me',
        'female': 'Volunteer regularly for a cause that matters to me',
        'other': 'Volunteer regularly for a cause that matters to me',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Travel to my dream destination somewhere in the world',
        'female': 'Travel to my dream destination somewhere in the world',
        'other': 'Travel to my dream destination somewhere in the world',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Complete a degree or certificate program',
        'female': 'Complete a degree or certificate program',
        'other': 'Complete a degree or certificate program',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Forgive someone who hurt me',
        'female': 'Forgive someone who hurt me',
        'other': 'Forgive someone who hurt me',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Buy my own home',
        'female': 'Buy my own home',
        'other': 'Buy my own home',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Give a talk to an audience',
        'female': 'Give a talk to an audience',
        'other': 'Give a talk to an audience',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Go skydiving',
        'female': 'Go skydiving',
        'other': 'Go skydiving',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Learn to surf',
        'female': 'Learn to surf',
        'other': 'Learn to surf',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Adopt a pet',
        'female': 'Adopt a pet',
        'other': 'Adopt a pet',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Start a podcast or blog',
        'female': 'Start a podcast or blog',
        'other': 'Start a podcast or blog',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Plant and tend my own garden',
        'female': 'Plant and tend my own garden',
        'other': 'Plant and tend my own garden',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Get a motorcycle or boat license',
        'female': 'Get a motorcycle or boat license',
        'other': 'Get a motorcycle or boat license',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Get a driver\'s license',
        'female': 'Get a driver\'s license',
        'other': 'Get a driver\'s license',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Overcome my greatest fear',
        'female': 'Overcome my greatest fear',
        'other': 'Overcome my greatest fear',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'See the Northern Lights',
        'female': 'See the Northern Lights',
        'other': 'See the Northern Lights',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Start or grow a family',
        'female': 'Start or grow a family',
        'other': 'Start or grow a family',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Develop an invention or app, or obtain a patent',
        'female': 'Develop an invention or app, or obtain a patent',
        'other': 'Develop an invention or app, or obtain a patent',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Take part in a Vipassana workshop or silent retreat',
        'female': 'Take part in a Vipassana workshop or silent retreat',
        'other': 'Take part in a Vipassana workshop or silent retreat',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Write a song or musical piece',
        'female': 'Write a song or musical piece',
        'other': 'Write a song or musical piece',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Organize a large family or social gathering',
        'female': 'Organize a large family or social gathering',
        'other': 'Organize a large family or social gathering',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Learn to cook a gourmet meal',
        'female': 'Learn to cook a gourmet meal',
        'other': 'Learn to cook a gourmet meal',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Achieve financial independence',
        'female': 'Achieve financial independence',
        'other': 'Achieve financial independence',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Exhibit my work in an art or photography exhibition',
        'female': 'Exhibit my work in an art or photography exhibition',
        'other': 'Exhibit my work in an art or photography exhibition',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Donate a meaningful amount to a nonprofit',
        'female': 'Donate a meaningful amount to a nonprofit',
        'other': 'Donate a meaningful amount to a nonprofit',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Get angry less often',
        'female': 'Get angry less often',
        'other': 'Get angry less often',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Find a romantic relationship',
        'female': 'Find a romantic relationship',
        'other': 'Find a romantic relationship',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Earn more money',
        'female': 'Earn more money',
        'other': 'Earn more money',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPagePhone(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Phone',
        'female': 'Phone',
        'other': 'Phone',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Name',
        'female': 'Name',
        'other': 'Name',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Who are the people who support me, that I can turn to if I am in distress or thinking about self-harm',
        'female': 'Who are the people who support me, that I can turn to if I am in distress or thinking about self-harm',
        'other': 'Who are the people who support me, that I can turn to if I am in distress or thinking about self-harm',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'The people who love me and will help me get through the tough moments are:',
        'female': 'The people who love me and will help me get through the tough moments are:',
        'other': 'The people who love me and will help me get through the tough moments are:',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageManualTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Add manually',
        'female': 'Add manually',
        'other': 'Add manually',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageContactImportTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Add from contacts list',
        'female': 'Add from contacts list',
        'other': 'Add from contacts list',
      },
    );
    return '$_temp0';
  }

  @override
  String saveButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Save',
        'female': 'Save',
        'other': 'Save',
      },
    );
    return '$_temp0';
  }

  @override
  String closeButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Cancel',
        'female': 'Cancel',
        'other': 'Cancel',
      },
    );
    return '$_temp0';
  }

  @override
  String nextButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Continue',
        'female': 'Continue',
        'other': 'Continue',
      },
    );
    return '$_temp0';
  }

  @override
  String showMoreButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Show more',
        'female': 'Show more',
        'other': 'Show more',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageNext(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To the Questionnaire',
        'female': 'To the Questionnaire',
        'other': 'To the Questionnaire',
      },
    );
    return '$_temp0';
  }

  @override
  String saveAndQuitButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To menu',
        'female': 'To menu',
        'other': 'To menu',
      },
    );
    return '$_temp0';
  }

  @override
  String confirmButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Confirm',
        'female': 'Confirm',
        'other': 'Confirm',
      },
    );
    return '$_temp0';
  }

  @override
  String deleteButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Delete',
        'female': 'Delete',
        'other': 'Delete',
      },
    );
    return '$_temp0';
  }

  @override
  String menu(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Menu',
        'female': 'Menu',
        'other': 'Menu',
      },
    );
    return '$_temp0';
  }

  @override
  String notifications(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Reminders',
        'female': 'Reminders',
        'other': 'Reminders',
      },
    );
    return '$_temp0';
  }

  @override
  String home(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Home',
        'female': 'Home',
        'other': 'Home',
      },
    );
    return '$_temp0';
  }

  @override
  String skipButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Skip',
        'female': 'Skip',
        'other': 'Skip',
      },
    );
    return '$_temp0';
  }

  @override
  String select(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Select',
        'female': 'Select',
        'other': 'Select',
      },
    );
    return '$_temp0';
  }

  @override
  String backButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Go back',
        'female': 'Go back',
        'other': 'Go back',
      },
    );
    return '$_temp0';
  }

  @override
  String dialButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Call',
        'female': 'Call',
        'other': 'Call',
      },
    );
    return '$_temp0';
  }

  @override
  String yourContacts(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Your contacts',
        'female': 'Your contacts',
        'other': 'Your contacts',
      },
    );
    return '$_temp0';
  }

  @override
  String emergencyNumbers(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Emergency Numbers',
        'female': 'Emergency Numbers',
        'other': 'Emergency Numbers',
      },
    );
    return '$_temp0';
  }

  @override
  String get sosShareLocation => 'Share Location';

  @override
  String get sosShareLocationTooltip => 'Share your current location';

  @override
  String get sosShareLocationMessage => 'I am here and I need your help.';

  @override
  String get sosShareLocationUnavailable =>
      'Your current location could not be obtained.';

  @override
  String get sosShareLocationServicesDisabled =>
      'Your current location could not be obtained. Please enable location services.';

  @override
  String get sosShareLocationShareFailed =>
      'Your SOS help message could not be shared. Please try again.';

  @override
  String get personalPlanShareFailed =>
      'Your Personal Plan could not be shared. Please try again.';

  @override
  String get sosShareMessage => 'Share SOS Message';

  @override
  String get sosShareMessageTooltip => 'Share your SOS help message';

  @override
  String get sosSharePersonalPlan => 'Share Personal Plan during a crisis';

  @override
  String get sosDeliveryOptionsTitle => 'Choose a delivery option';

  @override
  String get sosDeliveryChooseApp => 'Choose an app';

  @override
  String get sosDeliverySendToContact => 'Send to a personal contact';

  @override
  String get sosDeliveryOpenMapApp => 'Open in a map app';

  @override
  String get sosDeliveryContactPickerTitle => 'Choose a personal contact';

  @override
  String get sosDeliveryNoContactsMessage =>
      'No personal contacts are available. Add one to send an SOS message directly.';

  @override
  String get sosDeliveryContactsNeedAttention =>
      'Your saved contacts need to be updated before they can be used for SOS delivery.';

  @override
  String sosDeliveryMethodTitle(String contact) {
    return 'Choose how to send to $contact';
  }

  @override
  String get sosDeliverySms => 'Text message (SMS)';

  @override
  String get sosDeliveryWhatsAppInternationalNumber =>
      'To send with WhatsApp, choose the country code and enter the full phone number.';

  @override
  String get contactPhoneCountryCodeHint =>
      'Select a country code; it will be saved with the local phone number.';

  @override
  String get sosDeliveryEditContacts => 'Edit contacts';

  @override
  String phonePageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'You are not alone! If you are in distress right now, please reach out to one of the contacts listed here',
        'female': 'You are not alone! If you are in distress right now, please reach out to one of the contacts listed here',
        'other': 'You are not alone! If you are in distress right now, please reach out to one of the contacts listed here',
      },
    );
    return '$_temp0';
  }

  @override
  String get whatsApp => 'WhatsApp';

  @override
  String get thanks => 'thanks';

  @override
  String get trait => 'trait';

  @override
  String get link => 'Link to site';

  @override
  String get gallery => 'Gallery';

  @override
  String get camera => 'Camera';

  @override
  String addImageButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Add Image',
        'female': 'Add Image',
        'other': 'Add Image',
      },
    );
    return '$_temp0';
  }

  @override
  String addImageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Where to add from',
        'female': 'Where to add from',
        'other': 'Where to add from',
      },
    );
    return '$_temp0';
  }

  @override
  String feelGoodTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Encouraging and uplifting images',
        'female': 'Encouraging and uplifting images',
        'other': 'Encouraging and uplifting images',
      },
    );
    return '$_temp0';
  }

  @override
  String feelGoodSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'It is recommended to add encouraging, uplifting, and joyful images. Smiling pictures of family, friends, hobbies, successful trips, and more',
        'female': 'It is recommended to add encouraging, uplifting, and joyful images. Smiling pictures of family, friends, hobbies, successful trips, and more',
        'other': 'It is recommended to add encouraging, uplifting, and joyful images. Smiling pictures of family, friends, hobbies, successful trips, and more',
      },
    );
    return '$_temp0';
  }

  @override
  String get male => 'Male';

  @override
  String get notWillingToSay => 'Not interested sharing';

  @override
  String get noPermissionAllowedText => 'Permission not granted';

  @override
  String get female => 'Female';

  @override
  String get nonBinary => 'Non binary';

  @override
  String showAll(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Show all',
        'female': 'Show all',
        'other': 'Show all',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationPageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Add a reminder to use Living Positively',
        'female': 'Add a reminder to use Living Positively',
        'other': 'Add a reminder to use Living Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationSetTimeText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Schedule a reminder for the selected time',
        'female': 'Schedule a reminder for the selected time',
        'other': 'Schedule a reminder for the selected time',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationShowExampleNotification(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Show an example reminder',
        'female': 'Show an example reminder',
        'other': 'Show an example reminder',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationCancelNotification(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Cancel current notification',
        'female': 'Cancel current notification',
        'other': 'Cancel current notification',
      },
    );
    return '$_temp0';
  }

  @override
  String finishedDownloading(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'finishedDownloading',
        'female': 'finishedDownloading',
        'other': 'finishedDownloading',
      },
    );
    return '$_temp0';
  }

  @override
  String downloadFailed(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'download failed',
        'female': 'download failed',
        'other': 'download failed',
      },
    );
    return '$_temp0';
  }

  @override
  String selectLanguage(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Select language',
        'female': 'Select language',
        'other': 'Select language',
      },
    );
    return '$_temp0';
  }

  @override
  String get validateEmpty => 'Field cannot be empty';

  @override
  String get moreVideos => 'More videos';

  @override
  String get noVideosAvailableForLocale =>
      'No videos available for your locale, sorry.';

  @override
  String get confirmResetTitle => 'Are you sure?';

  @override
  String get shareRoutineMessage =>
      'Here is my personal plan that is meant to help keep me safe. I’m sending it to you because, in my view, you also have a part in it. I hope this works for you. I would greatly appreciate your agreement to take part in it if needed. Many thanks in advance, and I look forward to your reply.';

  @override
  String get shareOptions => 'Share Options';

  @override
  String get shareFile => 'Share file of personal plan';

  @override
  String get shareRoutine => 'Share text to involve supporters';

  @override
  String get shareEmergency => 'Share text in case of crises';

  @override
  String get shareEmergencyMessage =>
      'I’m not doing well and I need help. I would appreciate your support in activating my personal plan. Thank you in advance.';

  @override
  String get informationCollectionDisclaimer =>
      'Information Collected:\n\nThe application only collects anonymous and statistical data for the purpose of analysis and service improvement. This data cannot identify any individual user. Among the data collected:\n• General app usage data (e.g., pages viewed, frequency of use).\n• Technical information about the device and system (Device type, OS version).\n• Anonymous location data – collected solely for analyzing trends and usage patterns, without linking to any identifiable user.\n';

  @override
  String get addingContactDisclaimer =>
      'We do not save your contacts, it is for your own use.';

  @override
  String notifyOnscheduledNotification(Object time) {
    return 'Reminder set for $time';
  }

  @override
  String newTraitOrThanks(Object item) {
    return 'New $item';
  }

  @override
  String todoListName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Gratitude Journal',
        'female': 'Gratitude Journal',
        'other': 'Gratitude Journal',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What will help me now, even small steps are progress',
        'female': 'What will help me now, even small steps are progress',
        'other': 'What will help me now, even small steps are progress',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I have strengths',
        'female': 'I have strengths',
        'other': 'I have strengths',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'ve already faced challenges in the past',
        'female': 'I\'ve already faced challenges in the past',
        'other': 'I\'ve already faced challenges in the past',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Mood changes like the weather, which is not constant',
        'female': 'Mood changes like the weather, which is not constant',
        'other': 'Mood changes like the weather, which is not constant',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Emotions are fleeting and change',
        'female': 'Emotions are fleeting and change',
        'other': 'Emotions are fleeting and change',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am able',
        'female': 'I am able',
        'other': 'I am able',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I have strength',
        'female': 'I have strength',
        'other': 'I have strength',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m learning to relax',
        'female': 'I\'m learning to relax',
        'other': 'I\'m learning to relax',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'After the declines come the ascents',
        'female': 'After the declines come the ascents',
        'other': 'After the declines come the ascents',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'It\'s okay to cry',
        'female': 'It\'s okay to cry',
        'other': 'It\'s okay to cry',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thanks for the help',
        'female': 'Thanks for the help',
        'other': 'Thanks for the help',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Take a moment to smile',
        'female': 'Take a moment to smile',
        'other': 'Take a moment to smile',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Remember to breathe',
        'female': 'Remember to breathe',
        'other': 'Remember to breathe',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Routine creates stability',
        'female': 'Routine creates stability',
        'other': 'Routine creates stability',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Movement releases tension',
        'female': 'Movement releases tension',
        'other': 'Movement releases tension',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'It\'s okay to ask for help',
        'female': 'It\'s okay to ask for help',
        'other': 'It\'s okay to ask for help',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'It\'s okay not to be okay',
        'female': 'It\'s okay not to be okay',
        'other': 'It\'s okay not to be okay',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Keep the pace that is right for you',
        'female': 'Keep the pace that is right for you',
        'other': 'Keep the pace that is right for you',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What gives you the strength to continue?',
        'female': 'What gives you the strength to continue?',
        'other': 'What gives you the strength to continue?',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am capable of overcoming my challenges',
        'female': 'I am capable of overcoming my challenges',
        'other': 'I am capable of overcoming my challenges',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am capable of calming down my body and mind',
        'female': 'I am capable of calming down my body and mind',
        'other': 'I am capable of calming down my body and mind',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I have self compassion',
        'female': 'I have self compassion',
        'other': 'I have self compassion',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am strong and capable',
        'female': 'I am strong and capable',
        'other': 'I am strong and capable',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m learning to accept myself',
        'female': 'I\'m learning to accept myself',
        'other': 'I\'m learning to accept myself',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I accept myself as I am',
        'female': 'I accept myself as I am',
        'other': 'I accept myself as I am',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m learning to notice my positive traits',
        'female': 'I\'m learning to notice my positive traits',
        'other': 'I\'m learning to notice my positive traits',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I recognise my emotions and I allow them to pass',
        'female': 'I recognise my emotions and I allow them to pass',
        'other': 'I recognise my emotions and I allow them to pass',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Emotions can naturally change',
        'female': 'Emotions can naturally change',
        'other': 'Emotions can naturally change',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Positive self talk leads to self esteem',
        'female': 'Positive self talk leads to self esteem',
        'other': 'Positive self talk leads to self esteem',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Daily practice leads to improvement',
        'female': 'Daily practice leads to improvement',
        'other': 'Daily practice leads to improvement',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'You are not alone!',
        'female': 'You are not alone!',
        'other': 'You are not alone!',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Daily practice improves my mood, continuing is worth it',
        'female': 'Daily practice improves my mood, continuing is worth it',
        'other': 'Daily practice improves my mood, continuing is worth it',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am valuable',
        'female': 'I am valuable',
        'other': 'I am valuable',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I believe in my capabilities',
        'female': 'I believe in my capabilities',
        'other': 'I believe in my capabilities',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo34(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am worth it',
        'female': 'I am worth it',
        'other': 'I am worth it',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo35(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m working on feeling better',
        'female': 'I\'m working on feeling better',
        'other': 'I\'m working on feeling better',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo36(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Life is worth it',
        'female': 'Life is worth it',
        'other': 'Life is worth it',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo37(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Studies show that thoughts affect emotions',
        'female': 'Studies show that thoughts affect emotions',
        'other': 'Studies show that thoughts affect emotions',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo38(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I deserve to be happy',
        'female': 'I deserve to be happy',
        'other': 'I deserve to be happy',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo39(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I can and I will',
        'female': 'I can and I will',
        'other': 'I can and I will',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo40(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'You are great just the way you are',
        'female': 'You are great just the way you are',
        'other': 'You are great just the way you are',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thanks for having easier moments',
        'female': 'Thanks for having easier moments',
        'other': 'Thanks for having easier moments',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thank you for a good meal',
        'female': 'Thank you for a good meal',
        'other': 'Thank you for a good meal',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thank you for being able to train',
        'female': 'Thank you for being able to train',
        'other': 'Thank you for being able to train',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thanks for a good conversation',
        'female': 'Thanks for a good conversation',
        'other': 'Thanks for a good conversation',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thank you for sleeping well',
        'female': 'Thank you for sleeping well',
        'other': 'Thank you for sleeping well',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thank you for succeeding',
        'female': 'Thank you for succeeding',
        'other': 'Thank you for succeeding',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thank you for spending time with',
        'female': 'Thank you for spending time with',
        'other': 'Thank you for spending time with',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thanks for the weather',
        'female': 'Thanks for the weather',
        'other': 'Thanks for the weather',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thank you for having a home',
        'female': 'Thank you for having a home',
        'other': 'Thank you for having a home',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thank you for good health',
        'female': 'Thank you for good health',
        'other': 'Thank you for good health',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thanks for family',
        'female': 'Thanks for family',
        'other': 'Thanks for family',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thank you for friends',
        'female': 'Thank you for friends',
        'other': 'Thank you for friends',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I know how to ask for help',
        'female': 'I know how to ask for help',
        'other': 'I know how to ask for help',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am friendly',
        'female': 'I am friendly',
        'other': 'I am friendly',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am a good friend',
        'female': 'I am a good friend',
        'other': 'I am a good friend',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m ready to invest',
        'female': 'I\'m ready to invest',
        'other': 'I\'m ready to invest',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am creative',
        'female': 'I am creative',
        'other': 'I am creative',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am capable',
        'female': 'I am capable',
        'other': 'I am capable',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I have strengths',
        'female': 'I have strengths',
        'other': 'I have strengths',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I know how to drive',
        'female': 'I know how to drive',
        'other': 'I know how to drive',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m open to experiences',
        'female': 'I\'m open to experiences',
        'other': 'I\'m open to experiences',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I have perseverance and patience',
        'female': 'I have perseverance and patience',
        'other': 'I have perseverance and patience',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am patient',
        'female': 'I am patient',
        'other': 'I am patient',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am sporty',
        'female': 'I am sporty',
        'other': 'I am sporty',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am able',
        'female': 'I am able',
        'other': 'I am able',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m good at organizing',
        'female': 'I\'m good at organizing',
        'other': 'I\'m good at organizing',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I know how to play',
        'female': 'I know how to play',
        'other': 'I know how to play',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I know how to cook',
        'female': 'I know how to cook',
        'other': 'I know how to cook',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am a good father',
        'female': 'I am a good father',
        'other': 'I am a good father',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am strong',
        'female': 'I am strong',
        'other': 'I am strong',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am smart',
        'female': 'I am smart',
        'other': 'I am smart',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I am beautiful',
        'female': 'I am beautiful',
        'other': 'I am beautiful',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I\'m funny',
        'female': 'I\'m funny',
        'other': 'I\'m funny',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Watching the news',
        'female': 'Watching the news',
        'other': 'Watching the news',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Tension with those close to me',
        'female': 'Tension with those close to me',
        'other': 'Tension with those close to me',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Multiple arguments or disputes',
        'female': 'Multiple arguments or disputes',
        'other': 'Multiple arguments or disputes',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'I have already faced challenges in the past',
        'female': 'I have already faced challenges in the past',
        'other': 'I have already faced challenges in the past',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Injustice, unfairness and lack of fairness',
        'female': 'Injustice, unfairness and lack of fairness',
        'other': 'Injustice, unfairness and lack of fairness',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Unemployment',
        'female': 'Unemployment',
        'other': 'Unemployment',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Loss',
        'female': 'Loss',
        'other': 'Loss',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Layoffs, unemployment',
        'female': 'Layoffs, unemployment',
        'other': 'Layoffs, unemployment',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Overload',
        'female': 'Overload',
        'other': 'Overload',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Feeling of financial scarcity',
        'female': 'Feeling of financial scarcity',
        'other': 'Feeling of financial scarcity',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Stress, multitasking',
        'female': 'Stress, multitasking',
        'other': 'Stress, multitasking',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Unfinished things',
        'female': 'Unfinished things',
        'other': 'Unfinished things',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Irregular diet',
        'female': 'Irregular diet',
        'other': 'Irregular diet',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'War',
        'female': 'War',
        'other': 'War',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Closed',
        'female': 'Closed',
        'other': 'Closed',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Sleep deprivation',
        'female': 'Sleep deprivation',
        'other': 'Sleep deprivation',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Death of loved ones',
        'female': 'Death of loved ones',
        'other': 'Death of loved ones',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Loss of stability and routine',
        'female': 'Loss of stability and routine',
        'other': 'Loss of stability and routine',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'When I don\'t have time to release energy and aggression',
        'female': 'When I don\'t have time to release energy and aggression',
        'other': 'When I don\'t have time to release energy and aggression',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Stimulus overload, uncertainty, and transitions',
        'female': 'Stimulus overload, uncertainty, and transitions',
        'other': 'Stimulus overload, uncertainty, and transitions',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Help me with shared projects that give meaning',
        'female': 'Help me with shared projects that give meaning',
        'other': 'Help me with shared projects that give meaning',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To find out what\'s happening to me and think with me about a way to cope',
        'female': 'To find out what\'s happening to me and think with me about a way to cope',
        'other': 'To find out what\'s happening to me and think with me about a way to cope',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Let me be included in collaborative work',
        'female': 'Let me be included in collaborative work',
        'other': 'Let me be included in collaborative work',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Let them visit me',
        'female': 'Let them visit me',
        'other': 'Let them visit me',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Let them invite me to play or play a game',
        'female': 'Let them invite me to play or play a game',
        'other': 'Let them invite me to play or play a game',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Let me be invited to a shared activity',
        'female': 'Let me be invited to a shared activity',
        'other': 'Let me be invited to a shared activity',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'They encourage me to sleep enough',
        'female': 'They encourage me to sleep enough',
        'other': 'They encourage me to sleep enough',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Don\'t stay alone',
        'female': 'Don\'t stay alone',
        'other': 'Don\'t stay alone',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Let them invite me to a meal',
        'female': 'Let them invite me to a meal',
        'other': 'Let them invite me to a meal',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To receive nourishing food',
        'female': 'To receive nourishing food',
        'other': 'To receive nourishing food',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To ask someone I trust to stay with me',
        'female': 'To ask someone I trust to stay with me',
        'other': 'To ask someone I trust to stay with me',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Let me be invited to a walk, hike, or physical activity',
        'female': 'Let me be invited to a walk, hike, or physical activity',
        'other': 'Let me be invited to a walk, hike, or physical activity',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Avoid places that make me feel unsafe',
        'female': 'Avoid places that make me feel unsafe',
        'other': 'Avoid places that make me feel unsafe',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To leave only a small amount of my medication with me',
        'female': 'To leave only a small amount of my medication with me',
        'other': 'To leave only a small amount of my medication with me',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'And the rest to entrust to someone I trust',
        'female': 'And the rest to entrust to someone I trust',
        'other': 'And the rest to entrust to someone I trust',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To ask someone else to remove things from me that could be used to harm myself',
        'female': 'To ask someone else to remove things from me that could be used to harm myself',
        'other': 'To ask someone else to remove things from me that could be used to harm myself',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'that they will ask me',
        'female': 'that they will ask me',
        'other': 'that they will ask me',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Removing or depositing personal weapon',
        'female': 'Removing or depositing personal weapon',
        'other': 'Removing or depositing personal weapon',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Storing medications in a locked box',
        'female': 'Storing medications in a locked box',
        'other': 'Storing medications in a locked box',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Choosing someone to keep your medications for you',
        'female': 'Choosing someone to keep your medications for you',
        'other': 'Choosing someone to keep your medications for you',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Having someone stay with me, not being alone',
        'female': 'Having someone stay with me, not being alone',
        'other': 'Having someone stay with me, not being alone',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Mindfulness',
        'female': 'Mindfulness',
        'other': 'Mindfulness',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Regular couple/social time during the week',
        'female': 'Regular couple/social time during the week',
        'other': 'Regular couple/social time during the week',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'List of strengths and advantages',
        'female': 'List of strengths and advantages',
        'other': 'List of strengths and advantages',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Gratitude journal',
        'female': 'Gratitude journal',
        'other': 'Gratitude journal',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To say when I have time to listen',
        'female': 'To say when I have time to listen',
        'other': 'To say when I have time to listen',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Slow down and try not to overload me too much',
        'female': 'Slow down and try not to overload me too much',
        'other': 'Slow down and try not to overload me too much',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To disconnect from daily tasks and screens',
        'female': 'To disconnect from daily tasks and screens',
        'other': 'To disconnect from daily tasks and screens',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To see sunlight',
        'female': 'To see sunlight',
        'other': 'To see sunlight',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Go out to nature',
        'female': 'Go out to nature',
        'other': 'Go out to nature',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Rest',
        'female': 'Rest',
        'other': 'Rest',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Quiet time for myself',
        'female': 'Quiet time for myself',
        'other': 'Quiet time for myself',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Brush your teeth to get a fresh taste in your mouth',
        'female': 'Brush your teeth to get a fresh taste in your mouth',
        'other': 'Brush your teeth to get a fresh taste in your mouth',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'or to take a chewing gum',
        'female': 'or to take a chewing gum',
        'other': 'or to take a chewing gum',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To receive a hug from someone I trust',
        'female': 'To receive a hug from someone I trust',
        'other': 'To receive a hug from someone I trust',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To tell myself: \'I am important\'',
        'female': 'To tell myself: \'I am important\'',
        'other': 'To tell myself: \'I am important\'',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'There are people who love me',
        'female': 'There are people who love me',
        'other': 'There are people who love me',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Focus on breathing / bodily sensations',
        'female': 'Focus on breathing / bodily sensations',
        'other': 'Focus on breathing / bodily sensations',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Taking a break by changing my location (e.g., moving to another room in the house)',
        'female': 'Taking a break by changing my location (e.g., moving to another room in the house)',
        'other': 'Taking a break by changing my location (e.g., moving to another room in the house)',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To go for a short walk outside',
        'female': 'To go for a short walk outside',
        'other': 'To go for a short walk outside',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Go outside for some fresh air (outside the house or even from the balcony)',
        'female': 'Go outside for some fresh air (outside the house or even from the balcony)',
        'other': 'Go outside for some fresh air (outside the house or even from the balcony)',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To watch clips',
        'female': 'To watch clips',
        'other': 'To watch clips',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Suicidal thoughts',
        'female': 'Suicidal thoughts',
        'other': 'Suicidal thoughts',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Low self-esteem',
        'female': 'Low self-esteem',
        'other': 'Low self-esteem',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Feeling like I don\'t matter',
        'female': 'Feeling like I don\'t matter',
        'other': 'Feeling like I don\'t matter',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Desire to burrow, hide, or disappear',
        'female': 'Desire to burrow, hide, or disappear',
        'other': 'Desire to burrow, hide, or disappear',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Severe fatigue',
        'female': 'Severe fatigue',
        'other': 'Severe fatigue',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Decrease in function',
        'female': 'Decrease in function',
        'other': 'Decrease in function',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Loss or decrease in strength',
        'female': 'Loss or decrease in strength',
        'other': 'Loss or decrease in strength',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Anxieties',
        'female': 'Anxieties',
        'other': 'Anxieties',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Reduced sexuality',
        'female': 'Reduced sexuality',
        'other': 'Reduced sexuality',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Apathy or indifference',
        'female': 'Apathy or indifference',
        'other': 'Apathy or indifference',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Oversensitivity',
        'female': 'Oversensitivity',
        'other': 'Oversensitivity',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Self-blame',
        'female': 'Self-blame',
        'other': 'Self-blame',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Proliferation and escalation of shopping',
        'female': 'Proliferation and escalation of shopping',
        'other': 'Proliferation and escalation of shopping',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Self-neglect',
        'female': 'Self-neglect',
        'other': 'Self-neglect',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Overconfidence',
        'female': 'Overconfidence',
        'other': 'Overconfidence',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'To do the minimum of the minimum - and even that with great effort',
        'female': 'To do the minimum of the minimum - and even that with great effort',
        'other': 'To do the minimum of the minimum - and even that with great effort',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Poor functioning',
        'female': 'Poor functioning',
        'other': 'Poor functioning',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Mind is racing',
        'female': 'Mind is racing',
        'other': 'Mind is racing',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Thoughts are racing and fast',
        'female': 'Thoughts are racing and fast',
        'other': 'Thoughts are racing and fast',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Lack of confidence',
        'female': 'Lack of confidence',
        'other': 'Lack of confidence',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Hesitation',
        'female': 'Hesitation',
        'other': 'Hesitation',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Slow and confused thoughts',
        'female': 'Slow and confused thoughts',
        'other': 'Slow and confused thoughts',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Increased extroversion',
        'female': 'Increased extroversion',
        'other': 'Increased extroversion',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Involvement',
        'female': 'Involvement',
        'other': 'Involvement',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Gathering',
        'female': 'Gathering',
        'other': 'Gathering',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Seclusion',
        'female': 'Seclusion',
        'other': 'Seclusion',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Filling every space of time',
        'female': 'Filling every space of time',
        'other': 'Filling every space of time',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Fear of being alone',
        'female': 'Fear of being alone',
        'other': 'Fear of being alone',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Fear of emptiness',
        'female': 'Fear of emptiness',
        'other': 'Fear of emptiness',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Extensive use of various media',
        'female': 'Extensive use of various media',
        'other': 'Extensive use of various media',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'More headaches',
        'female': 'More headaches',
        'other': 'More headaches',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Overeating',
        'female': 'Overeating',
        'other': 'Overeating',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Irregular sleep',
        'female': 'Irregular sleep',
        'other': 'Irregular sleep',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Insomnia or light sleep',
        'female': 'Insomnia or light sleep',
        'other': 'Insomnia or light sleep',
      },
    );
    return '$_temp0';
  }

  @override
  String get aboutPage1 =>
      'Living Positively is a platform designed to strengthen mental resilience, help cope with suicidal crisis situations, encourage self-management, create a personal support network, and promote better, higher-quality lives. It is developed by the clubhouse organization of the Amit Association.\n\nThis app utilizes tools from the field of positive psychology, illness management and recovery, and suicide prevention research.\n\nThe personal program combines a Relapse Prevention Plan from the IMR (Illness Management and Recovery) course along with the Safety Plan from Stanley and Brown.\n\nThe term \"Gratitude List\" was introduced to us by Dr. Shirley Yuval Yair for the gratitude journal and is published here with her approval.\n\nThe product is being developed in collaboration and mutual enrichment with the social incubator at the Technion, with the help of the development team.';

  @override
  String get aboutPage2 =>
      'The app is intended for personal use to improve mental resilience and provide support and assistance when needed in crisis situations.\n\nThe app cannot and is not designed to replace professional mental health providers. It does not replace professional diagnosis or psychotherapy. The purpose of the integrated tools is to help you and your environment improve quality of life and offer support during a crisis.\n\nYou can use the app for self-help purposes and/or integrate it as part of a therapeutic process with a professional. If you require diagnosis or personal treatment, it is important to consult a professional therapist. The use of the app is at your own personal responsibility.\n\nFor your attention: Your personal data in the app is stored only on your device! The app does not collect or transmit personal information, and it will never be used. You have the option to decide what to share from within, such as the personal plan, which is recommended to share with your close social network and/or therapeutic professionals. If you do not agree with the terms of use, please uninstall the app.';

  @override
  String get aboutTitle1 => 'About and Credits';

  @override
  String get aboutTitle2 => 'Terms of Use and Privacy';

  @override
  String aboutVersionLabel(String version) {
    return 'Living Positively App Version : $version';
  }

  @override
  String locationSelect(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Please select your location:',
        'female': 'Please select your location:',
        'other': 'Please select your location:',
      },
    );
    return '$_temp0';
  }

  @override
  String get disclaimerText =>
      'The application is designed for personal use to improve mental resilience and provide support in times of crisis.\n\nIt cannot and is not intended to replace professional mental health providers. It does not substitute for a professional diagnosis or psychotherapeutic treatment. The tools integrated into the application aim to assist you and your environment in enhancing quality of life and offering support during challenging times.\n\nYou may use the application for self-help purposes and/or as part of a therapeutic process with a professional provider. If you require diagnosis or personal treatment, it is important to consult a professional therapist. The use of the application is at your own personal responsibility.\n\nPlease note: Your personal data within the application is stored only on your device! The application does not collect or transmit any personal information, and such data will never be used. You have the option to decide what to share, such as your personal plan, which may be shared with close social contacts and/or therapeutic professionals.\n\nIf you do not agree with the terms of use, please remove the application. If you accept these terms, please click the \"Accept\" button.';

  @override
  String get shareButtonText => 'Share';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get shareAppMessage =>
      'Here is the app LP (Living Positively). I use it and recommend it, maybe it will be helpful for you too.';

  @override
  String locationDisclaimer(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Your location is only used in order to tailor the SOS numbers to your country.',
        'female': 'Your location is only used in order to tailor the SOS numbers to your country.',
        'other': 'Your location is only used in order to tailor the SOS numbers to your country.',
      },
    );
    return '$_temp0';
  }

  @override
  String callFailedMessage(String number) {
    return 'Couldn\'t open the dialer for $number';
  }

  @override
  String get couldNotOpenApp => 'Couldn\'t open the app';

  @override
  String get copyNumberAction => 'Copy number';

  @override
  String get numberCopiedToast => 'Number copied';

  @override
  String emergencyCountryFallback(String country) {
    return 'Showing default emergency numbers ($country). They may not connect from your current location.';
  }

  @override
  String get menuTooltip => 'Menu';

  @override
  String get addItemTooltip => 'Add';

  @override
  String get scrollToBottomTooltip => 'Scroll to bottom';

  @override
  String get downloadPlanTooltip => 'Download plan';

  @override
  String get sharePlanTooltip => 'Share plan';

  @override
  String get refreshPersonalPlanTooltip => 'Refresh personal plan';

  @override
  String get refreshQuoteTooltip => 'New quote';

  @override
  String get dismissQuoteTooltip => 'Dismiss quote';

  @override
  String callContactTooltip(String contact) {
    return 'Call $contact';
  }

  @override
  String get editEntryTooltip => 'Edit entry';

  @override
  String get deleteEntryTooltip => 'Delete entry';

  @override
  String get sosTooltip => 'SOS — emergency contacts';

  @override
  String get asyncLoadingLabel => 'Loading';

  @override
  String get asyncErrorMessage => 'Something went wrong.';

  @override
  String get asyncRetryButton => 'Try again';

  @override
  String get journalEmptyGuidance =>
      'Add your first gratitude note when you are ready.';

  @override
  String get positiveEmptyGuidance =>
      'Add one quality you want to remember today.';

  @override
  String get confirmDeleteEntryTitle => 'Delete this entry?';

  @override
  String get confirmDeleteEntryMessage => 'This cannot be undone.';

  @override
  String get nameRequiredError => 'Please enter a name.';

  @override
  String get contactNameRequiredError => 'Please enter a contact name.';

  @override
  String get contactPhoneRequiredError => 'Please enter a phone number.';

  @override
  String get contactPhoneInvalidError =>
      'Please enter a dialable phone number.';

  @override
  String get contactEditTooltip => 'Edit contact';

  @override
  String get contactSaveTooltip => 'Save contact';

  @override
  String get contactCancelTooltip => 'Cancel editing';

  @override
  String get contactDeleteTooltip => 'Delete contact';

  @override
  String get confirmDeleteContactTitle => 'Delete this contact?';

  @override
  String get confirmDeleteContactMessage =>
      'This removes the contact from your emergency contact list.';

  @override
  String get quoteDismissedMessage => 'Quote dismissed.';

  @override
  String get quoteUndoAction => 'Undo';

  @override
  String get quotesUnavailableMessage => 'No quote is available right now.';

  @override
  String get wellnessTranscriptTitle => 'Transcript';

  @override
  String get wellnessVideoUnavailableMessage =>
      'This video is unavailable right now.';

  @override
  String get wellnessVideoDataUnavailableMessage =>
      'Videos cannot be shown right now.';

  @override
  String get disclaimerPageTitle => 'Disclaimer';

  @override
  String get disclaimerSummary => 'Review and accept terms to continue.';

  @override
  String get disclaimerPurposeTitle => 'App purpose';

  @override
  String get disclaimerInformationTitle => 'Information and privacy';

  @override
  String get disclaimerConsentTitle => 'Consent';

  @override
  String get disclaimerConsentMessage =>
      'If you accept these terms, press Confirm to continue.';

  @override
  String get phoneContactDisclaimerSummary =>
      'Contacts are saved for your personal use.';

  @override
  String get phoneContactDisclaimerMoreTooltip => 'Contact storage information';

  @override
  String get feelGoodDeleteTitle => 'Delete this photo?';

  @override
  String get feelGoodDeleteMessage => 'This removes the photo from Feel Good.';

  @override
  String get feelGoodBackTooltip => 'Back to photos';

  @override
  String get feelGoodRotateTooltip => 'Rotate photo';

  @override
  String get feelGoodDownloadTooltip => 'Download photo';

  @override
  String get feelGoodDeleteTooltip => 'Delete photo';

  @override
  String get confirmDeletePlanAnswerTitle => 'Delete this answer?';

  @override
  String get confirmDeletePlanAnswerMessage =>
      'This removes the answer from your personal plan.';

  @override
  String get reminders => 'Reminders';

  @override
  String get myPlan => 'My Plan';

  @override
  String get traitsListTitle => 'List of virtues';

  @override
  String get gratitudeListTitle => 'Gratitude list';

  @override
  String get myPlanSubTitle => 'Things that will do me good now';

  @override
  String get warningSignsTitle => 'My warning signs';

  @override
  String get warningSignsSubTitle =>
      'If a warning sign appears, activate your personal safety plan. Fill in your warning signs';

  @override
  String get addWarningSign => 'Add warning sign';

  @override
  String traitsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Where I shine. Read daily',
        'female': 'Where I shine. Read daily',
        'other': 'Where I shine. Read daily',
      },
    );
    return '$_temp0';
  }

  @override
  String gratitudeSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'What am I grateful for today',
        'female': 'What am I grateful for today',
        'other': 'What am I grateful for today',
      },
    );
    return '$_temp0';
  }

  @override
  String get ourSuggestion => 'Our suggestion';

  @override
  String deepBreathSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Take a deep breath',
        'female': 'Take a deep breath',
        'other': 'Take a deep breath',
      },
    );
    return '$_temp0';
  }

  @override
  String stretchBodySuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Stretch your body',
        'female': 'Stretch your body',
        'other': 'Stretch your body',
      },
    );
    return '$_temp0';
  }

  @override
  String drinkWaterSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Drink some water',
        'female': 'Drink some water',
        'other': 'Drink some water',
      },
    );
    return '$_temp0';
  }

  @override
  String shortBreakSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Take a short break',
        'female': 'Take a short break',
        'other': 'Take a short break',
      },
    );
    return '$_temp0';
  }

  @override
  String lookForwardSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Smile and look forward',
        'female': 'Smile and look forward',
        'other': 'Smile and look forward',
      },
    );
    return '$_temp0';
  }

  @override
  String get notificationCustomMessageLabel =>
      'Write a custom reminder message (optional):';

  @override
  String get notificationCustomMessageHint => 'Enter reminder message...';

  @override
  String get speechDictationAction => 'Dictate text';

  @override
  String get speechDictationDisclosureTitle => 'Use voice dictation?';

  @override
  String get speechDictationDisclosureMessage =>
      'Your device or browser may send speech to a speech-recognition service for processing. This app does not store audio or send dictated text to analytics. Recognition providers’ policies may apply. You can review and edit the text before saving.';

  @override
  String get speechDictationDisclosureAccept => 'Continue';

  @override
  String get speechDictationDisclosureDecline => 'Not now';

  @override
  String get speechDictationLanguagePickerTitle =>
      'Choose a dictation language';

  @override
  String get speechDictationListeningLabel => 'Listening…';

  @override
  String get speechDictationStopAndApplyAction => 'Stop and apply';

  @override
  String get speechDictationDiscardAction => 'Discard';

  @override
  String get speechDictationUnavailable =>
      'Voice dictation is unavailable on this device.';

  @override
  String get speechDictationError =>
      'Voice dictation could not be completed. Please try again.';

  @override
  String get speechDictationTooLong =>
      'The dictated text is too long for this field.';

  @override
  String get speechDictationPhoneInvalid =>
      'The dictated phone number is not valid for the selected country.';

  @override
  String get notificationsPermissionDeniedTitle => 'Notifications Blocked';

  @override
  String get notificationsPermissionDeniedBody =>
      'To receive reminders, allow notifications in your device settings';

  @override
  String get notificationsOpenSettings => 'Open Settings';

  @override
  String get notificationsEnable => 'Enable Notifications';

  @override
  String get notificationsSetTime => 'Set time';

  @override
  String get notificationsDebugPanelEnabled => 'Reminder debug panel enabled';

  @override
  String get notificationsDebugPanelHidden => 'Reminder debug panel hidden';

  @override
  String get resetReminderCancellationFailed =>
      'Couldn\'t cancel the reminder. Your data has not been reset.';

  @override
  String get resetDataFailed => 'Couldn\'t reset your data. Please try again.';

  @override
  String get authLoginTab => 'Sign In';

  @override
  String get authSignupTab => 'Sign Up';

  @override
  String get authSkip => 'Continue without an account';

  @override
  String get authEmailHint => 'Email address';

  @override
  String get authPasswordHint => 'Your password';

  @override
  String get authConfirmPasswordHint => 'Confirm password';

  @override
  String get authNameHint => 'Full name';

  @override
  String get authLoginButton => 'Sign In';

  @override
  String get authSignupButton => 'Create Account';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authGoogleButton => 'Continue with Google';

  @override
  String get authAppleButton => 'Continue with Apple';

  @override
  String get authEmailSignIn => 'Sign in with email';

  @override
  String get authLandingIntro =>
      'Your personal plan for hard moments, always within reach.';

  @override
  String get authGuestNote =>
      'Without an account, everything is saved on this device only. You can connect an account later to back up and sync.';

  @override
  String get authEmailFieldLabel => 'Your email';

  @override
  String get authFieldRequired => 'Required';

  @override
  String get authErrorInvalidEmail => 'Invalid email address';

  @override
  String get authErrorWeakPassword => 'Password must be at least 6 characters';

  @override
  String get authErrorPasswordMismatch => 'Passwords don\'t match';

  @override
  String get authErrorUserNotFound =>
      'The email/password combination is incorrect';

  @override
  String get authErrorEmailInUse => 'An account with this email already exists';

  @override
  String get authErrorGeneric => 'An error occurred. Please try again.';

  @override
  String get authErrorGoogleInterrupted =>
      'Sign-in was interrupted. Please try again.';

  @override
  String get authErrorGoogleUiUnavailable =>
      'Sign-in could not open. Return to this screen and try again.';

  @override
  String get authErrorGoogleRestart =>
      'Google sign-in could not start. Close and reopen the app before trying again. If it still fails, contact support.';

  @override
  String get authErrorGoogleCleanupPending =>
      'Google sign-out is still finishing. Try again shortly. If sign-in remains unavailable, close and reopen the app.';

  @override
  String get authForgotPasswordTitle => 'Reset Password';

  @override
  String get authForgotPasswordHint => 'Enter your email address';

  @override
  String get authForgotPasswordButton => 'Send Reset Link';

  @override
  String get authForgotPasswordSuccess => 'Check your email for a reset link';

  @override
  String get authSignOut => 'Sign Out';

  @override
  String get accountDetails => 'Account details';

  @override
  String get deletionReceiptTitle => 'Account deletion status';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deletionSave => 'Save a copy first';

  @override
  String get deletionWarning =>
      'Deleting your account removes your profile and reminders. It also erases your personal plan, journal, photos and other app data on this device, including earlier work as a guest.';

  @override
  String get deletionCopies =>
      'You can go back now to save anything you need. Copies outside the app stay where you saved them. Other devices may need to reconnect.';

  @override
  String get deletionTiming =>
      'Deletion starts as soon as the server accepts your request and cannot be undone. Retries may take longer. We keep a record of the request for 30 days after completion to show its status and prevent duplicates.';

  @override
  String get deletionVerify => 'Verify identity';

  @override
  String get deletionVerifyHint =>
      'Verify this account first. You’ll confirm deletion in the next step.';

  @override
  String get deletionVerifyFailed =>
      'We couldn’t verify this account. Check your connection and try again with the same account.';

  @override
  String get deletionAppleRecovery =>
      'This account is linked to Apple. To delete it, use an iPhone with Sign in with Apple or contact support. Support will verify ownership and ask you to confirm deletion. Never share passwords or codes.';

  @override
  String get deletionUnavailable =>
      'We can’t verify this account here. Sign in again on a device that supports your sign-in method.';

  @override
  String get deletionConfirm => 'Permanently delete this account?';

  @override
  String get deletionConfirmAction => 'Delete permanently';

  @override
  String get deletionBack => 'Go back';

  @override
  String get deletionRejected =>
      'The request wasn’t accepted. Verify your account again to retry.';

  @override
  String get deletionContactSupport => 'Contact support';

  @override
  String get deletionCheckStatus => 'Retry deletion';

  @override
  String get deletionPending =>
      'Your request was accepted. Account deletion is in progress.';

  @override
  String get deletionComplete => 'Your account has been deleted.';

  @override
  String get deletionUnknown =>
      'Your request may already be underway. Retry or contact support if you can’t sign in.';

  @override
  String get deletionCleanupFailed =>
      'Your request was accepted. Try again to finish removing data from this device.';

  @override
  String get deletionDone => 'Done';

  @override
  String get authSignOutConfirmTitle => 'Sign Out?';

  @override
  String get authSignOutConfirmBody =>
      'You will need to sign in again to access all features.';

  @override
  String get authNotSignedInTitle => 'Sign In to Enable Notifications';

  @override
  String get authNotSignedInBody =>
      'Create an account or sign in to set up daily reminders.';

  @override
  String get authNotSignedInButton => 'Sign In';

  @override
  String get moodMedicineTitle => 'Mood Tracker & Personal Medicine';

  @override
  String get moodMedicineSubtitle =>
      'Notice patterns in your mood and everyday activities.';

  @override
  String get moodMedicineQuickCheckIn => 'Quick check-in';

  @override
  String get moodMedicineCheckIn => 'Check in';

  @override
  String get moodMedicineHowFeel => 'How are you feeling right now?';

  @override
  String get moodMedicineChooseMood => 'Choose one mood';

  @override
  String get moodMedicineMoodVeryLow => 'Very low';

  @override
  String get moodMedicineMoodLow => 'Low';

  @override
  String get moodMedicineMoodOkay => 'Okay';

  @override
  String get moodMedicineMoodGood => 'Good';

  @override
  String get moodMedicineMoodVeryGood => 'Very good';

  @override
  String get moodMedicineEmotions => 'Emotions';

  @override
  String get moodMedicineEmotionsHint => 'Choose any emotions that fit.';

  @override
  String get moodMedicineEmotionCalm => 'Calm';

  @override
  String get moodMedicineEmotionSad => 'Sad';

  @override
  String get moodMedicineEmotionAnxious => 'Anxious';

  @override
  String get moodMedicineEmotionIrritated => 'Irritated';

  @override
  String get moodMedicineEmotionTired => 'Tired';

  @override
  String get moodMedicineEmotionGrateful => 'Grateful';

  @override
  String get moodMedicineEmotionHopeful => 'Hopeful';

  @override
  String get moodMedicineEmotionOverwhelmed => 'Overwhelmed';

  @override
  String get moodMedicineEmotionLonely => 'Lonely';

  @override
  String get moodMedicineEmotionEnergized => 'Energized';

  @override
  String get moodMedicineManageEmotions => 'Manage emotions';

  @override
  String get moodMedicineEmotionsInList => 'In your list';

  @override
  String get moodMedicineMoreEmotions => 'More emotions';

  @override
  String get moodMedicineCustomEmotions => 'Your emotions';

  @override
  String get moodMedicineAdd => 'Add';

  @override
  String get moodMedicineAddCustomEmotion => 'Add personal emotion';

  @override
  String get moodMedicineEditCustomEmotion => 'Edit personal emotion';

  @override
  String get moodMedicineEmotionName => 'Emotion name';

  @override
  String get moodMedicineEmotionNameRequired => 'Enter an emotion name.';

  @override
  String get moodMedicineEmotionDuplicate =>
      'This emotion already exists. If you don\'t see it in your list, look under \"More emotions\".';

  @override
  String get moodMedicineDeleteEmotionTitle => 'Delete this emotion?';

  @override
  String get moodMedicineDeleteEmotionBody =>
      'It will no longer appear in future check-ins. Past check-ins keep its saved name.';

  @override
  String get moodMedicineDeleteEmotionConfirm => 'Delete emotion';

  @override
  String get moodMedicineEmotionsEmpty =>
      'No emotions in your list. You can add some in \"Manage emotions\".';

  @override
  String get moodMedicineActivityIcon => 'Icon';

  @override
  String get moodMedicineActivityIconDefault => 'Heart (default)';

  @override
  String get moodMedicineActivityColor => 'Color';

  @override
  String get moodMedicineColorGrey => 'Grey';

  @override
  String get moodMedicineColorPurple => 'Purple';

  @override
  String get moodMedicineColorBlue => 'Blue';

  @override
  String get moodMedicineColorGreen => 'Green';

  @override
  String get moodMedicineColorOrange => 'Orange';

  @override
  String get moodMedicineColorRed => 'Red';

  @override
  String get moodMedicineEmotionJoyful => 'Joyful';

  @override
  String get moodMedicineEmotionContent => 'Content';

  @override
  String get moodMedicineEmotionProud => 'Proud';

  @override
  String get moodMedicineEmotionLoved => 'Loved';

  @override
  String get moodMedicineEmotionConnected => 'Connected';

  @override
  String get moodMedicineEmotionExcited => 'Excited';

  @override
  String get moodMedicineEmotionMotivated => 'Motivated';

  @override
  String get moodMedicineEmotionRelieved => 'Relieved';

  @override
  String get moodMedicineEmotionPeaceful => 'Peaceful';

  @override
  String get moodMedicineEmotionCurious => 'Curious';

  @override
  String get moodMedicineEmotionInspired => 'Inspired';

  @override
  String get moodMedicineEmotionConfident => 'Confident';

  @override
  String get moodMedicineEmotionAngry => 'Angry';

  @override
  String get moodMedicineEmotionFrustrated => 'Frustrated';

  @override
  String get moodMedicineEmotionStressed => 'Stressed';

  @override
  String get moodMedicineEmotionDisappointed => 'Disappointed';

  @override
  String get moodMedicineEmotionHurt => 'Hurt';

  @override
  String get moodMedicineEmotionInsecure => 'Insecure';

  @override
  String get moodMedicineEmotionConfused => 'Confused';

  @override
  String get moodMedicineEmotionFearful => 'Fearful';

  @override
  String get moodMedicineEmotionBored => 'Bored';

  @override
  String get moodMedicineEmotionEmpty => 'Empty';

  @override
  String get moodMedicineEmotionRestless => 'Restless';

  @override
  String get moodMedicineEmotionGuilt => 'Guilt';

  @override
  String get moodMedicineOptionalNote => 'Optional note';

  @override
  String get moodMedicineNoteHint => 'What would you like to remember?';

  @override
  String get moodMedicineNotePrivacy =>
      'Notes stay on this device and are excluded from reports unless you choose to include them.';

  @override
  String get moodMedicineContinue => 'Continue';

  @override
  String get moodMedicineBack => 'Back';

  @override
  String get moodMedicineSave => 'Save check-in';

  @override
  String get moodMedicineSaving => 'Saving…';

  @override
  String get moodMedicineCancel => 'Cancel';

  @override
  String get moodMedicineClose => 'Close';

  @override
  String get moodMedicineCheckInSaved => 'Check-in saved.';

  @override
  String get moodMedicineCheckInPrompt => 'A quick check-in for today';

  @override
  String get moodMedicineCheckInPromptBody =>
      'You have not saved a mood check-in today. A minute is enough.';

  @override
  String get moodMedicineActivities => 'Activities';

  @override
  String get moodMedicineActivitiesHint =>
      'Select anything that was part of your day.';

  @override
  String get moodMedicineManageActivities => 'Manage activities';

  @override
  String get moodMedicineDefaultActivities => 'Suggested activities';

  @override
  String get moodMedicineHiddenActivities => 'Hidden activities';

  @override
  String get moodMedicineCustomActivities => 'Your activities';

  @override
  String get moodMedicineNoCustomActivities => 'No personal activities yet.';

  @override
  String get moodMedicineNoActivitiesSelected => 'No activities selected';

  @override
  String get moodMedicineHide => 'Hide';

  @override
  String get moodMedicineRestore => 'Restore';

  @override
  String get moodMedicineEdit => 'Edit';

  @override
  String get moodMedicineDelete => 'Delete';

  @override
  String get moodMedicineAddCustomActivity => 'Add personal activity';

  @override
  String get moodMedicineEditCustomActivity => 'Edit personal activity';

  @override
  String get moodMedicineActivityName => 'Activity name';

  @override
  String get moodMedicineActivityNameHint => 'For example, gardening';

  @override
  String get moodMedicineActivityNameRequired => 'Enter an activity name.';

  @override
  String get moodMedicineSaveActivity => 'Save activity';

  @override
  String get moodMedicineDeleteActivityTitle => 'Delete this activity?';

  @override
  String get moodMedicineDeleteActivityBody =>
      'It will no longer appear in future check-ins. Past check-ins keep its saved name.';

  @override
  String get moodMedicineDeleteActivityConfirm => 'Delete activity';

  @override
  String get moodMedicineActivityHistoryNote =>
      'Changing or deleting an activity does not change your past check-ins.';

  @override
  String get moodMedicineActivityPhysicalActivity => 'Movement';

  @override
  String get moodMedicineActivityPhysicalActivityDescription =>
      'Log a walk, stretching, sport, active travel, or another movement you enjoy.';

  @override
  String get moodMedicineActivityPhysicalActivityGuidance =>
      'WHO guidance for adults includes 150–300 minutes of moderate activity, or 75–150 minutes of vigorous activity, each week. Any amount of movement is better than none.';

  @override
  String get moodMedicineActivityRestorativeSleep => 'Sleep';

  @override
  String get moodMedicineActivityRestorativeSleepDescription =>
      'Notice a sleep routine, rest, or a night of sleep that felt restorative to you.';

  @override
  String get moodMedicineActivityRestorativeSleepGuidance =>
      'CDC says adults ages 18–60 generally need 7 or more hours of sleep each night; needs change with age.';

  @override
  String get moodMedicineActivityNourishingMeal => 'Nourishing meal';

  @override
  String get moodMedicineActivityNourishingMealDescription =>
      'Notice a regular meal, hydration, or another food choice that supported your day.';

  @override
  String get moodMedicineActivityNourishingMealGuidance =>
      'NIMH includes healthy, regular meals and hydration among everyday self-care ideas.';

  @override
  String get moodMedicineActivitySocialConnection => 'Social connection';

  @override
  String get moodMedicineActivitySocialConnectionDescription =>
      'Log a message, call, shared activity, or another meaningful connection.';

  @override
  String get moodMedicineActivitySocialConnectionGuidance =>
      'CDC suggests small acts of connection and notes that there is no official dose or guideline for social connection.';

  @override
  String get moodMedicineActivityDaylightNature => 'Daylight and nature';

  @override
  String get moodMedicineActivityDaylightNatureDescription =>
      'Notice time outdoors, daylight, or a moment in nature that mattered to you.';

  @override
  String get moodMedicineActivityDaylightNatureGuidance =>
      'NIMH lists spending time in nature among activities that some people enjoy as part of self-care.';

  @override
  String get moodMedicineActivityMusic => 'Music';

  @override
  String get moodMedicineActivityMusicDescription =>
      'Log listening to, playing, or making music if it was part of your day.';

  @override
  String get moodMedicineActivityMusicGuidance =>
      'NIMH lists listening to music among activities that some people enjoy as part of self-care.';

  @override
  String get moodMedicineActivityLaughter => 'Laughter';

  @override
  String get moodMedicineActivityLaughterDescription =>
      'Log a moment of laughter or lightness that was meaningful to you.';

  @override
  String get moodMedicineActivityLaughterGuidance =>
      'This is a personal observation, not a treatment or a promise about how you should feel.';

  @override
  String get moodMedicineActivityActsOfKindness => 'Acts of kindness';

  @override
  String get moodMedicineActivityActsOfKindnessDescription =>
      'Log a small act of care, giving, or helping that mattered to you.';

  @override
  String get moodMedicineActivityActsOfKindnessGuidance =>
      'Connection can include small acts of giving and receiving; choose what feels appropriate for you.';

  @override
  String get moodMedicineSource => 'Source';

  @override
  String get moodMedicineOpenSource => 'Open';

  @override
  String get moodMedicineSourceWhoPhysicalActivity => 'WHO: Physical activity';

  @override
  String get moodMedicineSourceCdcSleep => 'CDC: About sleep';

  @override
  String get moodMedicineSourceNimhSelfCare =>
      'NIMH: Caring for your mental health';

  @override
  String get moodMedicineSourceCdcConnection =>
      'CDC: Improving social connectedness';

  @override
  String get moodMedicineEducation => 'Personal medicine';

  @override
  String get moodMedicineEducationDoseTitle => 'D.O.S.E. in context';

  @override
  String get moodMedicineEducationDoseIntro =>
      'D.O.S.E. is a popular wellbeing shorthand for dopamine, oxytocin, serotonin, and endorphins. It can be a prompt to notice what supports you, not a rule about what your body should do.';

  @override
  String get moodMedicineEducationDisclaimer =>
      'This education is not medical advice, diagnosis, or treatment. Activities do not reliably or definitively release a particular brain chemical. Speak with a qualified professional about health concerns.';

  @override
  String get moodMedicineDoseDopamine => 'Dopamine';

  @override
  String get moodMedicineDoseDopamineDescription =>
      'A neurotransmitter involved in several brain functions, including reward, movement, and motivation.';

  @override
  String get moodMedicineDoseOxytocin => 'Oxytocin';

  @override
  String get moodMedicineDoseOxytocinDescription =>
      'A hormone and neurotransmitter involved in social bonding and other body functions.';

  @override
  String get moodMedicineDoseSerotonin => 'Serotonin';

  @override
  String get moodMedicineDoseSerotoninDescription =>
      'A neurotransmitter involved in many body functions, including mood, sleep, and digestion.';

  @override
  String get moodMedicineDoseEndorphins => 'Endorphins';

  @override
  String get moodMedicineDoseEndorphinsDescription =>
      'Naturally occurring opioid peptides involved in pain and stress responses.';

  @override
  String get moodMedicineVideoTitle => 'Personal medicine video';

  @override
  String get moodMedicineVideoPlaceholder =>
      'A short educational video will be available here soon.';

  @override
  String get moodMedicineInsights => 'Insights';

  @override
  String get moodMedicineViewInsights => 'View insights';

  @override
  String get moodMedicineToday => 'Today';

  @override
  String get moodMedicineWeek => 'Week';

  @override
  String get moodMedicineMonth => 'Month';

  @override
  String get moodMedicineYear => 'Year';

  @override
  String get moodMedicineTrend => 'Mood trend';

  @override
  String moodMedicineTrendSummary(String range, String summary) {
    return 'Mood trend for $range: $summary';
  }

  @override
  String get moodMedicineActivitiesOverlay => 'Activities in these check-ins';

  @override
  String get moodMedicineEachCheckIn => 'Mood at each check-in';

  @override
  String get moodMedicineNoEntries => 'No check-ins in this range yet.';

  @override
  String moodMedicineTrendOmitted(int limit, int omitted) {
    String _temp0 = intl.Intl.pluralLogic(
      omitted,
      locale: localeName,
      other: '$omitted older check-ins are not shown.',
      one: '1 older check-in is not shown.',
    );
    return 'Showing the latest $limit check-ins; $_temp0';
  }

  @override
  String get moodMedicineOneEntry =>
      'One check-in is saved. More check-ins will make the trend clearer.';

  @override
  String get moodMedicineAssociation => 'Activity association';

  @override
  String get moodMedicineAssociationExplanation =>
      'This compares daily mood averages on days with an activity and days without it. It shows an association, not a cause.';

  @override
  String get moodMedicineAssociationUnavailable =>
      'At least three logged days with and three without an activity are needed to show an association.';

  @override
  String moodMedicineAssociationSummary(
    String activity,
    String withMood,
    String withoutMood,
  ) {
    return 'On days you logged $activity, the daily average was $withMood; on other logged days it was $withoutMood.';
  }

  @override
  String get moodMedicineWithActivity => 'Days with activity';

  @override
  String get moodMedicineWithoutActivity => 'Days without activity';

  @override
  String get moodMedicineAssociationNotCausation =>
      'Association does not mean causation.';

  @override
  String get moodMedicineExport => 'Export report';

  @override
  String get moodMedicineExportReportTitle => 'Mood Tracker report';

  @override
  String get moodMedicineExportRange => 'Date range';

  @override
  String get moodMedicineExportPdf => 'PDF';

  @override
  String get moodMedicineExportPng => 'Image (PNG)';

  @override
  String get moodMedicineShare => 'Share';

  @override
  String get moodMedicineDownload => 'Download';

  @override
  String get moodMedicinePreparingExport => 'Preparing report…';

  @override
  String get moodMedicineIncludeNotes => 'Include personal notes';

  @override
  String get moodMedicineNotesPrivacy =>
      'Off by default. Notes can contain sensitive information and are included only when you turn this on.';

  @override
  String get moodMedicineNotesExcluded => 'Personal notes are not included.';

  @override
  String get moodMedicineExportSources => 'Educational sources';

  @override
  String get moodMedicineExportError =>
      'The report could not be prepared. Please try again.';

  @override
  String get moodMedicineRetry => 'Retry';

  @override
  String get moodMedicineSaveFailed =>
      'Your check-in was not saved. Your draft is still here.';

  @override
  String get moodMedicineLoading => 'Loading your mood tracker…';

  @override
  String get moodMedicineNotMedicalAdvice =>
      'This tool supports self-reflection and is not medical advice, diagnosis, or treatment.';

  @override
  String get moodMedicineReportNoNotes => 'No personal notes included';

  @override
  String get moodMedicineView => 'View';

  @override
  String get moodMedicinePreviewPdf => 'PDF preview';

  @override
  String get moodMedicinePreviewPng => 'Image preview';

  @override
  String get moodMedicinePreviewError =>
      'The report preview could not be opened. Please try again.';

  @override
  String get moodMedicinePngPrintGuidance =>
      'For reliable printing of long reports, choose PDF.';

  @override
  String get moodMedicinePngTooLarge =>
      'This PNG report is too large. Choose PDF for a reliable report.';

  @override
  String get moodMedicineRecoveryTitle => 'Mood history needs attention';

  @override
  String get moodMedicineRecoveryBody =>
      'Your saved Mood Medicine history could not be read. Retry to keep it, or discard only this unreadable history and start a new empty one.';

  @override
  String get moodMedicineDiscardUnreadable => 'Discard unreadable history';

  @override
  String get moodMedicineDiscardUnreadableTitle =>
      'Discard unreadable mood history?';

  @override
  String get moodMedicineDiscardUnreadableBody =>
      'This replaces only Mood Medicine history on this device with an empty history. This cannot be undone.';

  @override
  String get breathingTitle => 'Remember to Breathe';

  @override
  String get breathingIntro =>
      'Take a moment for yourself with eight gentle breathing cycles.';

  @override
  String get breathingGuidance =>
      'For the first few times, it is highly recommended to practice lying down or sitting comfortably. Gently place one hand on your stomach and the other on your chest, and feel how the hand on your stomach rises on the inhale and sinks on the exhale.';

  @override
  String get breathingCredits =>
      'The \'Remember to Breathe\' practice was inspired by the Breathe2Relax app by T2 / US Department of Defense. The feature relies on research protocols for physiological regulation, combined with insights and guidance from lived-experience experts in mental health and rehabilitation, to strengthen mental resilience in the Living Positively app.';

  @override
  String get breathingInfo => 'About this practice';

  @override
  String get breathingExplanation =>
      'Shallow breathing often moves the upper chest. With diaphragmatic breathing, breathe gently through your nose and allow your belly to rise as you inhale and settle as you exhale. Choose a comfortable pace. You can pause or stop whenever you wish.';

  @override
  String get breathingQuickStart => 'Quick start';

  @override
  String get breathingCustomize => 'Customize';

  @override
  String get breathingHistory => 'Practice history';

  @override
  String get breathingBasic => 'Basic practice';

  @override
  String get breathingBox => 'Box breathing';

  @override
  String get breathingCustom => 'Custom practice';

  @override
  String get breathingStart => 'Start selected practice';

  @override
  String get breathingSkip => 'Skip';

  @override
  String get breathingNext => 'Next';

  @override
  String get breathingSave => 'Save settings';

  @override
  String get breathingBack => 'Back';

  @override
  String breathingStep(int step) {
    return 'Step $step of 3';
  }

  @override
  String get breathingBackground => 'Choose a background';

  @override
  String get breathingForest => 'Forest';

  @override
  String get breathingMountains => 'Mountains';

  @override
  String get breathingCosmos => 'Cosmos';

  @override
  String get breathingBeach => 'Beach';

  @override
  String get breathingFlowers => 'Flowers';

  @override
  String get breathingSunset => 'Sunset';

  @override
  String get breathingHouse => 'Minimalist house';

  @override
  String get breathingMonastery => 'Monastery';

  @override
  String get breathingPersonal => 'My photo';

  @override
  String get breathingChoosePhoto => 'Choose a personal photo';

  @override
  String get breathingPhotoLocal =>
      'One resized photo is remembered on this device. It is never uploaded.';

  @override
  String get breathingInhaleDuration => 'Inhale duration';

  @override
  String get breathingExhaleDuration => 'Exhale duration';

  @override
  String get breathingInhale => 'Breathe in';

  @override
  String get breathingExhale => 'Breathe out';

  @override
  String get breathingHold => 'Hold';

  @override
  String get breathingMeasure => 'Press and hold to measure';

  @override
  String get breathingMeasureHint =>
      'Release when your breath ends. Choose 3-9 seconds, or use the minus and plus buttons.';

  @override
  String breathingSeconds(num seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString seconds';
  }

  @override
  String get breathingDecrease => 'Decrease duration by one second';

  @override
  String get breathingIncrease => 'Increase duration by one second';

  @override
  String get breathingPreMessage =>
      'Let\'s check how you\'re doing right now. This practice is an invitation to relax and slow down.';

  @override
  String get breathingStressQuestion => 'How much stress do you feel? (1-10)';

  @override
  String get breathingNoRating => 'Not recorded';

  @override
  String get breathingBefore => 'Before';

  @override
  String get breathingAfter => 'After';

  @override
  String get breathingCompleteMessage =>
      'Well done. You gave your body and mind a moment of peace, relaxation, and slowing down. Every practice like this strengthens you.';

  @override
  String get breathingStoppedMessage =>
      'Every conscious breath you took is pure profit for you. It\'s excellent that you listened to your body and stopped when it felt right. You can come back and practice again anytime you want.';

  @override
  String get breathingPause => 'Pause';

  @override
  String get breathingPaused => 'Practice paused';

  @override
  String get breathingContinue => 'Continue';

  @override
  String get breathingRestart => 'Restart';

  @override
  String get breathingEnd => 'End practice';

  @override
  String get breathingDone => 'Done';

  @override
  String get breathingShowCircle => 'Show breathing circle';

  @override
  String get breathingHideCircle => 'Hide breathing circle';

  @override
  String get breathingShowText => 'Show guidance text';

  @override
  String get breathingHideText => 'Hide guidance text';

  @override
  String get breathingShowControls => 'Show controls';

  @override
  String get breathingHideControls => 'Hide controls';

  @override
  String breathingCycle(int cycle) {
    return 'Cycle $cycle of 8';
  }

  @override
  String breathingCompletedCycles(int cycles) {
    return 'Completed cycles: $cycles of 8';
  }

  @override
  String get breathingLoading => 'Loading your practice...';

  @override
  String get breathingRetry => 'Retry';

  @override
  String get breathingSaveFailed =>
      'Your changes have not been saved. You can retry before leaving.';

  @override
  String get breathingError =>
      'This action could not be completed. Your previous selection is still here.';

  @override
  String get breathingRecoveryTitle => 'Practice history needs attention';

  @override
  String get breathingRecoveryBody =>
      'Your saved practice data could not be read. Retry to keep it, or explicitly discard only unreadable breathing data.';

  @override
  String get breathingDiscard => 'Discard unreadable breathing data';

  @override
  String get breathingDiscardConfirm =>
      'This removes unreadable breathing settings, photo, and history on this device. It cannot be undone.';

  @override
  String get breathingCancel => 'Cancel';

  @override
  String get breathingLeaveWithoutSaving => 'Leave without saving';

  @override
  String get breathingHistoryEmpty => 'Your practice history will appear here.';

  @override
  String get breathingCompleted => 'Completed';

  @override
  String get breathingStopped => 'Ended early';

  @override
  String get reminderTitleFirst => 'Remind';

  @override
  String get reminderTitleSecond => 'Me';

  @override
  String get reminderPageSubtitle => 'Choose reminders to shape your day';

  @override
  String get reminderAppSection => 'APP REMINDER';

  @override
  String get reminderAppTitle => 'A Word of Resilience';

  @override
  String get reminderAppSubtitle =>
      'A gentle daily spark of comfort and hope, lighting your way';

  @override
  String get reminderQuickSection => 'QUICK REMINDERS';

  @override
  String get reminderCustomSection => 'CHOOSE OR CREATE YOUR OWN REMINDER';

  @override
  String get reminderActiveSection => 'ACTIVE REMINDERS';

  @override
  String get reminderEmojiLabel => 'Emoji';

  @override
  String get reminderLabelLabel => 'Reminder label';

  @override
  String get reminderAdd => 'Add reminder';

  @override
  String get reminderLimitReached =>
      'You can have up to 32 active reminders. Turn one off before adding another.';

  @override
  String get reminderRemove => 'Remove reminder';

  @override
  String get reminderQuickExercise => 'Exercise';

  @override
  String get reminderQuickPills => 'Take Pills';

  @override
  String get reminderQuickMeditate => 'Meditate';

  @override
  String get reminderQuickWater => 'Drink Water';

  @override
  String get reminderQuickRead => 'Read';

  @override
  String get reminderQuickSleep => 'Sleep';

  @override
  String get reminderQuickJournal => 'Write in Journal';

  @override
  String get reminderQuickStretch => 'Stretch';

  @override
  String get reminderQuickBreathe => 'Breathe';

  @override
  String get reminderQuickMusic => 'Play Music';

  @override
  String get reminderQuickFriend => 'Connect with a Friend';
}
