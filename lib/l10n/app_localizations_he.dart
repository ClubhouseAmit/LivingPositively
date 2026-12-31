// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get language => 'עברית';

  @override
  String get textDirection => 'rtl';

  @override
  String pageHomeWelcomeGender(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שלום לך גבר',
        'female': 'שלום לך אישה',
        'other': 'שלום לך',
      },
    );
    return '$_temp0';
  }

  @override
  String greetings(Object username) {
    return 'היי, $username';
  }

  @override
  String otherSuggestions(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הצעות אחרות',
        'female': 'הצעות אחרות',
        'other': 'הצעות אחרות',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionRestartGreeting(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ברוכים הבאים לLiving Positively',
        'female': 'ברוכים הבאים לLiving Positively',
        'other': 'ברוכים הבאים לLiving Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormPageTemplateAdd(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הוספה',
        'female': 'הוספה',
        'other': 'הוספה',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormPageTemplateAddOwn(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הוסף עוד משלך',
        'female': 'הוסיפי עוד משלך',
        'other': 'הוסף.י עוד משלך',
      },
    );
    return '$_temp0';
  }

  @override
  String addThanksFormThank(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה',
        'female': 'תודה',
        'other': 'תודה',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormEdit(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ערוך',
        'female': 'ערוך',
        'other': 'ערוך',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התחברות לLiving Positively',
        'female': 'התחברות לLiving Positively',
        'other': 'התחברות לLiving Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התחברות',
        'female': 'התחברות',
        'other': 'התחברות',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginGoogleButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התחברות באמצעות גוגל',
        'female': 'התחברות באמצעות גוגל',
        'other': 'התחברות באמצעות גוגל',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginNoAccount(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': '?אין לך חשבון',
        'female': '?אין לך חשבון',
        'other': '?אין לך חשבון',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginToSignup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לרישום',
        'female': 'לרישום',
        'other': 'לרישום',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לדילוג על הרישום',
        'female': 'לדילוג על הרישום',
        'other': 'לדילוג על הרישום',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הרשמה לLiving Positively',
        'female': 'הרשמה לLiving Positively',
        'other': 'הרשמה לLiving Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'רישום',
        'female': 'רישום',
        'other': 'רישום',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpExists(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': '?כבר יש לך חשבון',
        'female': '?כבר יש לך חשבון',
        'other': '?כבר יש לך חשבון',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpToLogin(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להתחברות',
        'female': 'להתחברות',
        'other': 'להתחברות',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageMyPlan(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התוכנית שלי',
        'female': 'התוכנית שלי',
        'other': 'התוכנית שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageAllPlan(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לכל התוכנית',
        'female': 'לכל התוכנית',
        'other': 'לכל התוכנית',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התוכנית האישית שלי',
        'female': 'התוכנית האישית שלי',
        'other': 'התוכנית האישית שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String get personalPlanPdfTitle => 'התוכנית האישית שלי';

  @override
  String personalPlanPdfTitleWithName(String username) {
    return 'התוכנית האישית של $username';
  }

  @override
  String personalPlanPageStartedDownload(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ההורדה החלה',
        'female': 'ההורדה החלה',
        'other': 'ההורדה החלה',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageFinishDownload(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התוכנית ירדה להורדות',
        'female': 'התוכנית ירדה להורדות',
        'other': 'התוכנית ירדה להורדות',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageFinish(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אישור',
        'female': 'אישור',
        'other': 'אישור',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageHasFilled(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לעדכון התוכנית',
        'female': 'לעדכון התוכנית',
        'other': 'לעדכון התוכנית',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageDidNotFill(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'למילוי',
        'female': 'למילוי',
        'other': 'למילוי',
      },
    );
    return '$_temp0';
  }

  @override
  String get personalPlanInfoTooltip => 'מידע על התוכנית האישית';

  @override
  String get personalPlanInfoTitle => 'התוכנית האישית שלך';

  @override
  String get personalPlanInfoVideo => 'צפייה בסרטון';

  @override
  String get personalPlanInfoReadText => 'קריאת הטקסט';

  @override
  String get personalPlanInfoClose => 'סגירה';

  @override
  String get personalPlanInfoIntro =>
      'תוכנית פעולה ורשת ביטחון מותאמת אישית לזיהוי מוקדם ומניעה של רגעי משבר, המבוססת על הכוחות הטבעיים שלך ושל סביבתך.';

  @override
  String get personalPlanInfoExplanation =>
      'התוכנית משלבת תובנות של מומחים מניסיון אישי, יחד עם כלים שהוכחו מחקרית ובשטח (SPI ו-RPP). מטרתה היא לסייע בפיתוח מודעות לסימני אזהרה אישיים המעידים על תחילתו או החרפתו של משבר, כדי לאפשר נקיטת פעולה לפני שתיווצר סכנה. בעזרת התוכנית ניתן:';

  @override
  String get personalPlanInfoBulletTriggers =>
      'לזהות מראש טריגרים וסימני אזהרה.';

  @override
  String get personalPlanInfoBulletSelfSoothing =>
      'לבחור כלים פשוטים להרגעה עצמית.';

  @override
  String get personalPlanInfoBulletSupportCircle =>
      'ליצור מעגל תמיכה של אנשים קרובים.';

  @override
  String get personalPlanInfoRecommendation =>
      'ההמלצה שלנו: כדאי למלא את התוכנית כעת, מתוך מקום של רוגע, ולשתף אותה בקלות עם אדם אהוב – כדי שתמיד תרגישו עטופים ומוכנים. אפשר למלא את התוכנית באופן עצמאי או בעזרה משותפת, ומומלץ לעדכן אותה מדי פעם, וכמובן לשתף אותה עם מי שמתאים.';

  @override
  String get personalPlanInfoFurtherReading =>
      '📖 לקריאה ולהרחבה על המודלים שעליהם מבוססת התוכנית:';

  @override
  String get personalPlanInfoSpi => 'מודל SPI (Safety Plan Intervention):';

  @override
  String get personalPlanInfoRpp => 'מודל RPP (Relapse Prevention Plan):';

  @override
  String homePagePersonalPlanMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התכנית שלי',
        'female': 'התכנית שלי',
        'other': 'התכנית שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String homePagePersonalPlanSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'דברים שיעשו לי טוב עכשיו',
        'female': 'דברים שיעשו לי טוב עכשיו',
        'other': 'דברים שיעשו לי טוב עכשיו',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageTraitsMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'רשימת מעלות',
        'female': 'רשימת מעלות',
        'other': 'רשימת מעלות',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageTraitsSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'במה אני חזק, מומלץ לקרוא פעם ביום',
        'female': 'במה אני חזקה, מומלץ לקרוא פעם ביום',
        'other': 'חוזקות שלי, מומלץ לקרוא פעם ביום',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThanksMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודו ליסט',
        'female': 'תודו ליסט',
        'other': 'תודו ליסט',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThanksSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'על מה אני מודה היום',
        'female': 'על מה אני מודה היום',
        'other': 'על מה אני מודה היום',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThankyouPopup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'זאת הדרך לחזק את שריר האושר החיובי שלך. ההמלצה היא כל יום להודות לפחות על 5 דברים בחיים שלך. יישר כוח וניפגש שוב מחר',
        'female': 'זאת הדרך לחזק את שריר האושר החיובי שלך. ההמלצה היא כל יום להודות לפחות על 5 דברים בחיים שלך. יישר כוח וניפגש שוב מחר',
        'other': ' זאת הדרך לחזק את שריר האושר החיובי שלך. ההמלצה היא כל יום להודות לפחות על 5 דברים בחיים שלך. יישר כוח וניפגש שוב מחר',
      },
    );
    return '$_temp0';
  }

  @override
  String homePagePositiveTraitPopup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ההמלצה היא כל יום להביט ברשימת המעלות שלך. וכשיש דבר מה להוסיף, לא להתבייש ולהוסיף ללא שיפוטיות ובלב שלם',
        'female': ' ההמלצה היא כל יום להביט ברשימת המעלות שלך. וכשיש דבר מה להוסיף, לא להתבייש ולהוסיף ללא שיפוטיות ובלב שלם',
        'other': ' ההמלצה היא כל יום להביט ברשימת המעלות שלך. וכשיש דבר מה להוסיף, לא להתבייש ולהוסיף ללא שיפוטיות ובלב שלם',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageGreetings(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'טוב לראות אותך :)',
        'female': 'טוב לראות אותך :)',
        'other': 'טוב לראות אותך :)',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageAbout(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אודות',
        'female': 'אודות',
        'other': 'אודות',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageWellnessTools(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'כלי תמיכה',
        'female': 'כלי תמיכה',
        'other': 'כלי תמיכה',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageFeelGood(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להרגיש טוב',
        'female': 'להרגיש טוב',
        'other': 'להרגיש טוב',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageSync(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'סנכרון מכשירים',
        'female': 'סנכרון מכשירים',
        'other': 'סנכרון מכשירים',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageBack(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'סגירה',
        'female': 'סגירה',
        'other': 'סגירה',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'איזה כיף!',
        'female': 'איזה כיף!',
        'other': 'איזה כיף!',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יצרת לך מדריך שיעזור לך ברגעי משבר! בוא ונכיר כלים נוספים לעזרה עצמית ולחוסן נפשי',
        'female': 'יצרת לך מדריך שיעזור לך ברגעי משבר! בואי ונכיר כלים נוספים לעזרה עצמית ולחוסן נפשי',
        'other': 'יצרת לך מדריך שיעזור לך ברגעי משבר! הבה ונכיר כלים נוספים לעזרה עצמית ולחוסן נפשי',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'עכשיו אתה יכול לשתף את התוכנית עם הקרובים אליך או להוריד אותה כקובץ',
        'female': 'עכשיו את יכולה לשתף את התוכנית עם הקרובים אלייך או להוריד אותה כקובץ',
        'other':
            'עכשיו ניתן לשתף את התוכנית עם הקרובים לך או להוריד אותה כקובץ',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageFinishButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'סיימתי!',
        'female': 'סיימתי!',
        'other': 'סיימתי!',
      },
    );
    return '$_temp0';
  }

  @override
  String get sharePageAddCustomCategory => '+ הוספת קטגוריה';

  @override
  String get sharePageCustomCategoryTitle => 'כותרת הקטגוריה';

  @override
  String get sharePageCustomCategoryDescription => 'תיאור';

  @override
  String get sharePageSaveCustomCategory => 'הוספת קטגוריה';

  @override
  String get customCategoryDeleteConfirmation => 'למחוק את הקטגוריה המותאמת?';

  @override
  String get builtInCategoryDeleteConfirmation => 'לנקות את החלק הזה בתוכנית?';

  @override
  String get customCategoryOptionEmpoweringQuotes =>
      'משפטים מחזקים שחשוב לי לזכור';

  @override
  String get customCategoryOptionPastEvents => 'אירועים מהעבר לתזכורת';

  @override
  String get customCategoryOptionAboutMe => 'דברים עלי שחשוב לי שנזכור';

  @override
  String get customCategoryOptionCustomInput => 'אפשרות לכתוב משהו מקורי משלי';

  @override
  String sharePageShareTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'איך תרצה לשתף את התוכנית?',
        'female': 'איך תרצי לשתף את התוכנית?',
        'other': 'איך תרצו לשתף את התוכנית?',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageEmergencySendButtonText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חירום',
        'female': 'חירום',
        'other': 'חירום',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageRoutineSendButtonText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שגרה',
        'female': 'שגרה',
        'other': 'שגרה',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'עדכון פרטים אישיים',
        'female': 'עדכון פרטים אישיים',
        'other': 'עדכון פרטים אישיים',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הגדרות משתמש',
        'female': 'הגדרות משתמש',
        'other': 'הגדרות משתמש',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsReset(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'איפוס חשבון',
        'female': 'איפוס חשבון',
        'other': 'איפוס חשבון',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מהו שמי?(אפשר גם לרשום כינוי)',
        'female': 'מהו שמי?(אפשר גם לרשום כינוי)',
        'other': 'מהו שמי?(אפשר גם לרשום כינוי)',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsGender(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'כיצד הייתי רוצה שיפנו אלי?',
        'female': 'כיצד הייתי רוצה שיפנו אלי?',
        'other': 'כיצד הייתי רוצה שיפנו אלי?',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsAge(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מהו גילי?',
        'female': 'מהו גילי?',
        'other': 'מהו גילי?',
      },
    );
    return '$_temp0';
  }

  @override
  String settings(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הגדרות',
        'female': 'הגדרות',
        'other': 'הגדרות',
      },
    );
    return '$_temp0';
  }

  @override
  String get darkModeSettingsTitle => 'מצב כהה';

  @override
  String get darkModeAlwaysLight => 'תמיד בהיר';

  @override
  String get darkModeAlwaysDark => 'תמיד כהה';

  @override
  String get darkModeSleepPromoting => 'מתוזמן';

  @override
  String get darkModeStartTime => 'שעת התחלה';

  @override
  String get darkModeEndTime => 'שעת סיום';

  @override
  String get onboardingAppearanceTitle => 'בחרו את מראה האפליקציה';

  @override
  String get onboardingAppearanceSubtitle =>
      'בחרו את התצוגה הנוחה לכם. אפשר לשנות זאת מאוחר יותר בהגדרות.';

  @override
  String introductionFormFirstPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מה ששומר עלי',
        'female': 'מה ששומר עלי',
        'other': 'מה ששומר עלי',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSubTitle1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Living Positively - לשיפור איכות החיים, הגברת החוסן והאושר',
        'female': 'Living Positively - לשיפור איכות החיים, הגברת החוסן והאושר',
        'other': 'Living Positively - לשיפור איכות החיים, הגברת החוסן והאושר',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSubTitle2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'כלים מעולים לעזרה עצמית ופיתוח חוסן נפשי.',
        'female': 'כלים מעולים לעזרה עצמית ופיתוח חוסן נפשי.',
        'other': 'כלים מעולים לעזרה עצמית ופיתוח חוסן נפשי.',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לדילוג',
        'female': 'לדילוג',
        'other': 'לדילוג',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'דלג על השאלון',
        'female': 'דלגי על השאלון',
        'other': 'דלג.י על השאלון',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageFillLater(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מלא אחר כך',
        'female': 'מלאי אחר כך',
        'other': 'מלא.י אחר כך',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התוכנית האישית שלי',
        'female': 'התוכנית האישית שלי',
        'other': 'התוכנית האישית שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSubTitle1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מוזמן ליצור תכנית אישית, שתיתן לך ולסביבה יד ברגעים שבהם הכל הופך ליותר מדי',
        'female': 'מוזמנת ליצור תכנית אישית, שתיתן לך ולסביבה יד ברגעים שבהם הכל הופך ליותר מדי',
        'other': 'הזמנה ליצור תכנית אישית, שתיתן לך ולסביבה יד ברגעים שבהם הכל הופך ליותר מדי',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSubTitle2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male':
            'מומלץ להקדיש כמה דקות עכשיו. כדי לעבור בקלות רגעי משבר עתידיים',
        'female':
            'מומלץ להקדיש כמה דקות עכשיו. כדי לעבור בקלות רגעי משבר עתידיים',
        'other':
            'מומלץ להקדיש כמה דקות עכשיו. כדי לעבור בקלות רגעי משבר עתידיים',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormSecondPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'בוא נכיר',
        'female': 'בואי נכיר',
        'other': 'בוא/י נכיר',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormSecondPageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'היי, שמחים שהגעת! נשמח להכיר אותך קצת כדי שנוכל לדעת איך לפנות אליך',
        'female': 'היי, שמחות שהגעת! נשמח להכיר אותך קצת כדי שנוכל לדעת איך לפנות אלייך',
        'other': 'היי, כיף שהגעת! נשמח להכיר אותך קצת כדי שנוכל לדעת איך לפנות בצורה הנוחה לך ביותר',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תזכורות לטריגרים נפוצים וגורמי הסלמה',
        'female': 'תזכורות לטריגרים נפוצים וגורמי הסלמה',
        'other': 'תזכורות לטריגרים נפוצים וגורמי הסלמה',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'גורמים ואירועים שהקשו עלי בעבר',
        'female': 'גורמים ואירועים שהקשו עלי בעבר',
        'other': 'גורמים ואירועים שהקשו עלי בעבר',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אין לך רעיון? הנה כמה הצעות',
        'female': 'אין לך רעיון? הנה כמה הצעות',
        'other': 'אין לך רעיון? הנה כמה הצעות',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לחץ כדי להוסיף אפשרויות המתאימות לך לתכנית האישית שלך',
        'female': 'לחץ כדי להוסיף אפשרויות המתאימות לך לתכנית האישית שלך',
        'other': 'לחץ כדי להוסיף אפשרויות המתאימות לך לתכנית האישית שלך',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'סימפטומים וסימני אזהרה',
        'female': 'סימפטומים וסימני אזהרה',
        'other': 'סימפטומים וסימני אזהרה',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תזכורות לדברים שהופיעו בעבר אצלי אישית',
        'female': 'תזכורות לדברים שהופיעו בעבר אצלי אישית',
        'other': 'תזכורות לדברים שהופיעו בעבר אצלי אישית',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אין לך רעיון? קבל כמה הצעות',
        'female': 'אין לך רעיון? קבלי כמה הצעות',
        'other': 'אין לך רעיון? הנה כמה הצעות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לחץ כדי להוסיף אפשרויות המתאימות לך לתכנית האישית שלך',
        'female': 'לחצי כדי להוסיף אפשרויות המתאימות לך לתכנית האישית שלך',
        'other': 'ללחוץ כדי להוסיף אפשרויות המתאימות לך לתכנית האישית שלך',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מה לעשות כדי לעזור לעצמי לאיזון ואורח חיים בריא WELLNESS TOOLS - תרופות אישיות',
        'female': 'מה לעשות כדי לעזור לעצמי לאיזון ואורח חיים בריא WELLNESS TOOLS - תרופות אישיות',
        'other': 'מה לעשות כדי לעזור לעצמי לאיזון ואורח חיים בריא WELLNESS TOOLS - תרופות אישיות',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מה עוזר לי לשפר את מצב הרוח, להירגע, להרגיש קצת פחות לחץ. דרכים שבהן כדאי לי להשתמש ולהיעזר כתחזוקה מונעת, וכשיש צורך במצבי חירום אפילו להגביר מינונים.',
        'female': 'דרכים שבהן כדאי לי להשתמש ולהיעזר כתחזוקה מונעת, וכשיש צורך במצבי חירום אפילו להגביר מינונים.',
        'other': 'דרכים שבהן כדאי לי להשתמש ולהיעזר כתחזוקה מונעת, וכשיש צורך במצבי חירום אפילו להגביר מינונים.',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אין לך רעיון? הנה כמה הצעות',
        'female': 'אין לך רעיון? הנה כמה הצעות',
        'other': 'אין לך רעיון? הנה כמה הצעות',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לחץ כדי להוסיף אפשרויות המתאימות לך לתכנית הבטחון שלך',
        'female': 'לחצי כדי להוסיף אפשרויות המתאימות לך לתכנית הבטחון שלך',
        'other': 'לחצ.י כדי להוסיף אפשרויות המתאימות לך לתכנית הבטחון שלך',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תמיכות ועזרה מהסביבה כשאני חווה סימני אזהרה מוקדמים, איך הייתי רוצה שיעזרו לי',
        'female': 'תמיכות ועזרה מהסביבה כשאני חווה סימני אזהרה מוקדמים, איך הייתי רוצה שיעזרו לי',
        'other': 'תמיכות ועזרה מהסביבה כשאני חווה סימני אזהרה מוקדמים, איך הייתי רוצה שיעזרו לי',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'דרכים שבהן הסביבה יכולה לעזור לי להתמודד.',
        'female': 'דרכים שבהן הסביבה יכולה לעזור לי להתמודד.',
        'other': 'דרכים שבהן הסביבה יכולה לעזור לי להתמודד.',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אין לך רעיון? קבל כמה הצעות',
        'female': 'אין לך רעיון? קבלי כמה הצעות',
        'other': 'אין לך רעיון? קבל.י כמה הצעות',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לחץ כדי להוסיף אפשרויות המתאימות לך לתכנית הבטחון שלך',
        'female': 'לחצי כדי להוסיף אפשרויות המתאימות לך לתכנית הבטחון שלך',
        'other': 'לחצ.י כדי להוסיף אפשרויות המתאימות לך לתכנית הבטחון שלך',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מה יעזור לי להפוך את המצב והסביבה לבטוחים יותר עבורי',
        'female': 'מה יעזור לי להפוך את המצב והסביבה לבטוחים יותר עבורי',
        'other': 'מה יעזור לי להפוך את המצב והסביבה לבטוחים יותר עבורי',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male':
            'צעדים שאוכל לעשות כדי להפוך את המצב והסביבה לבטוחים יותר עבורי',
        'female':
            'צעדים שאוכל לעשות כדי להפוך את המצב והסביבה לבטוחים יותר עבורי',
        'other':
            'צעדים שאוכל לעשות כדי להפוך את המצב והסביבה לבטוחים יותר עבורי',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חלומות, שאיפות ומטרות',
        'female': 'חלומות, שאיפות ומטרות',
        'other': 'חלומות, שאיפות ומטרות',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חלומות ומטרות שאני רוצה להגשים',
        'female': 'חלומות ומטרות שאני רוצה להגשים',
        'other': 'חלומות ומטרות שאני רוצה להגשים',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsAddOwn(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הוספת חלום או מטרה אישית משלי...',
        'female': 'הוספת חלום או מטרה אישית משלי...',
        'other': 'הוספת חלום או מטרה אישית משלי...',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לכתוב ולהוציא לאור ספר',
        'female': 'לכתוב ולהוציא לאור ספר',
        'other': 'לכתוב ולהוציא לאור ספר',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ללמוד שפה חדשה',
        'female': 'ללמוד שפה חדשה',
        'other': 'ללמוד שפה חדשה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לטוס בכדור פורח',
        'female': 'לטוס בכדור פורח',
        'other': 'לטוס בכדור פורח',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לרוץ מרתון או חצי מרתון',
        'female': 'לרוץ מרתון או חצי מרתון',
        'other': 'לרוץ מרתון או חצי מרתון',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לרוץ 5 קילומטר',
        'female': 'לרוץ 5 קילומטר',
        'other': 'לרוץ 5 קילומטר',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לפתוח עסק משלי',
        'female': 'לפתוח עסק משלי',
        'other': 'לפתוח עסק משלי',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ללמוד לנגן על כלי נגינה',
        'female': 'ללמוד לנגן על כלי נגינה',
        'other': 'ללמוד לנגן על כלי נגינה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להתנדב באופן קבוע למטרה שחשובה לי',
        'female': 'להתנדב באופן קבוע למטרה שחשובה לי',
        'other': 'להתנדב באופן קבוע למטרה שחשובה לי',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לטייל ביעד חלומותיי בעולם',
        'female': 'לטייל ביעד חלומותיי בעולם',
        'other': 'לטייל ביעד חלומותיי בעולם',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להשלים תואר או לימודי תעודה',
        'female': 'להשלים תואר או לימודי תעודה',
        'other': 'להשלים תואר או לימודי תעודה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לסלוח לאדם שפגע בי',
        'female': 'לסלוח לאדם שפגע בי',
        'other': 'לסלוח לאדם שפגע בי',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לקנות בית משלי',
        'female': 'לקנות בית משלי',
        'other': 'לקנות בית משלי',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להרצות מול קהל',
        'female': 'להרצות מול קהל',
        'other': 'להרצות מול קהל',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לצנוח צניחה חופשית',
        'female': 'לצנוח צניחה חופשית',
        'other': 'לצנוח צניחה חופשית',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ללמוד לגלוש בים',
        'female': 'ללמוד לגלוש בים',
        'other': 'ללמוד לגלוש בים',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לאמץ חיית מחמד',
        'female': 'לאמץ חיית מחמד',
        'other': 'לאמץ חיית מחמד',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להקים פודקאסט או בלוג',
        'female': 'להקים פודקאסט או בלוג',
        'other': 'להקים פודקאסט או בלוג',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לשתול ולטפח גינה משלי',
        'female': 'לשתול ולטפח גינה משלי',
        'other': 'לשתול ולטפח גינה משלי',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להוציא רישיון אופנוע או סירה',
        'female': 'להוציא רישיון אופנוע או סירה',
        'other': 'להוציא רישיון אופנוע או סירה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להוציא רשיון נהיגה',
        'female': 'להוציא רשיון נהיגה',
        'other': 'להוציא רשיון נהיגה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להתגבר על הפחד הכי גדול שלי',
        'female': 'להתגבר על הפחד הכי גדול שלי',
        'other': 'להתגבר על הפחד הכי גדול שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לראות את הזוהר הצפוני',
        'female': 'לראות את הזוהר הצפוני',
        'other': 'לראות את הזוהר הצפוני',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להקים משפחה או להרחיב אותה',
        'female': 'להקים משפחה או להרחיב אותה',
        'other': 'להקים משפחה או להרחיב אותה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לפתח המצאה, אפליקציה או פטנט',
        'female': 'לפתח המצאה, אפליקציה או פטנט',
        'other': 'לפתח המצאה, אפליקציה או פטנט',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להשתתף בסדנת ויפאסנה או ריטריט שתיקה',
        'female': 'להשתתף בסדנת ויפאסנה או ריטריט שתיקה',
        'other': 'להשתתף בסדנת ויפאסנה או ריטריט שתיקה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לכתוב שיר או יצירה מוזיקלית',
        'female': 'לכתוב שיר או יצירה מוזיקלית',
        'other': 'לכתוב שיר או יצירה מוזיקלית',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לארגן איחוד משפחתי או חברתי גדול',
        'female': 'לארגן איחוד משפחתי או חברתי גדול',
        'other': 'לארגן איחוד משפחתי או חברתי גדול',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ללמוד לבשל ארוחת גורמה',
        'female': 'ללמוד לבשל ארוחת גורמה',
        'other': 'ללמוד לבשל ארוחת גורמה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להגיע לעצמאות כלכלית',
        'female': 'להגיע לעצמאות כלכלית',
        'other': 'להגיע לעצמאות כלכלית',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להציג יצירות שלי בתערוכת אמנות/צילום',
        'female': 'להציג יצירות שלי בתערוכת אמנות/צילום',
        'other': 'להציג יצירות שלי בתערוכת אמנות/צילום',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לתרום סכום משמעותי לעמותה',
        'female': 'לתרום סכום משמעותי לעמותה',
        'other': 'לתרום סכום משמעותי לעמותה',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להתעצבן פחות',
        'female': 'להתעצבן פחות',
        'other': 'להתעצבן פחות',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'למצוא זוגיות',
        'female': 'למצוא זוגיות',
        'other': 'למצוא זוגיות',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להרוויח יותר כסף',
        'female': 'להרוויח יותר כסף',
        'other': 'להרוויח יותר כסף',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPagePhone(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'טלפון',
        'female': 'טלפון',
        'other': 'טלפון',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שם',
        'female': 'שם',
        'other': 'שם',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מי האנשים שתומכים בי, שאני יכול לפנות אליהם אם אני במצוקה או במחשבה על לפגוע בעצמי',
        'female': 'מי האנשים שתומכים בי, שאני יכולה לפנות אליהם אם אני במצוקה או במחשבה על לפגוע בעצמי',
        'other': 'מי האנשים שתומכים בי, שניתן לפנות אליהם אם אני במצוקה או במחשבה על לפגוע בעצמי',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'האנשים שאוהבים אותי ויעזרו לי לצלוח את הרגעים הקשים הם:',
        'female': 'האנשים שאוהבים אותי ויעזרו לי לצלוח את הרגעים הקשים הם:',
        'other': 'האנשים שאוהבים אותי ויעזרו לי לצלוח את הרגעים הקשים הם:',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageManualTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הוספה ידנית',
        'female': 'הוספה ידנית',
        'other': 'הוספה ידנית',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageContactImportTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הוספה מאנשי קשר',
        'female': 'הוספה מאנשי קשר',
        'other': 'הוספה מאנשי קשר',
      },
    );
    return '$_temp0';
  }

  @override
  String saveButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שמור',
        'female': 'שמרי',
        'other': 'שמור',
      },
    );
    return '$_temp0';
  }

  @override
  String closeButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'בטל',
        'female': 'בטלי',
        'other': 'בטל',
      },
    );
    return '$_temp0';
  }

  @override
  String nextButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'המשך',
        'female': 'המשיכי',
        'other': 'המשכ.י',
      },
    );
    return '$_temp0';
  }

  @override
  String showMoreButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להציג עוד',
        'female': 'להציג עוד',
        'other': 'להציג עוד',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageNext(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'למילוי השאלון',
        'female': 'למילוי השאלון',
        'other': 'למילוי השאלון',
      },
    );
    return '$_temp0';
  }

  @override
  String saveAndQuitButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לשמור ולצאת',
        'female': 'לשמור ולצאת',
        'other': 'לשמור ולצאת',
      },
    );
    return '$_temp0';
  }

  @override
  String confirmButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אישור',
        'female': 'אישור',
        'other': 'אישור',
      },
    );
    return '$_temp0';
  }

  @override
  String deleteButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מחיקה',
        'female': 'מחיקה',
        'other': 'מחיקה',
      },
    );
    return '$_temp0';
  }

  @override
  String menu(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תפריט',
        'female': 'תפריט',
        'other': 'תפריט',
      },
    );
    return '$_temp0';
  }

  @override
  String notifications(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תזכורות',
        'female': 'תזכורות',
        'other': 'תזכורות',
      },
    );
    return '$_temp0';
  }

  @override
  String home(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'בית',
        'female': 'בית',
        'other': 'בית',
      },
    );
    return '$_temp0';
  }

  @override
  String skipButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'דלג',
        'female': 'דלגי',
        'other': 'דלג.י',
      },
    );
    return '$_temp0';
  }

  @override
  String select(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'בחר',
        'female': 'בחרי',
        'other': 'בחר.י',
      },
    );
    return '$_temp0';
  }

  @override
  String backButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חזרה',
        'female': 'חזרה',
        'other': 'חזרה',
      },
    );
    return '$_temp0';
  }

  @override
  String dialButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חיוג',
        'female': 'חיוג',
        'other': 'חיוג',
      },
    );
    return '$_temp0';
  }

  @override
  String yourContacts(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אנשי הקשר שלך',
        'female': 'אנשי הקשר שלך',
        'other': 'אנשי הקשר שלך',
      },
    );
    return '$_temp0';
  }

  @override
  String emergencyNumbers(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מספרי חירום',
        'female': 'מספרי חירום',
        'other': 'מספרי חירום',
      },
    );
    return '$_temp0';
  }

  @override
  String get sosShareLocation => 'שיתוף מיקום';

  @override
  String get sosShareLocationTooltip => 'שיתוף המיקום הנוכחי שלך';

  @override
  String get sosShareLocationMessage => 'אני כאן ויש לי צורך בעזרתך';

  @override
  String get sosShareLocationUnavailable => 'לא ניתן לקבל את מיקומך הנוכחי.';

  @override
  String get sosShareLocationServicesDisabled =>
      'לא ניתן לקבל את מיקומך הנוכחי, נא להפעיל את שירותי המיקום';

  @override
  String get sosShareLocationShareFailed =>
      'לא ניתן היה לשתף את הודעת העזרה שלך. נסו שוב.';

  @override
  String get personalPlanShareFailed =>
      'לא ניתן היה לשתף את התוכנית האישית שלך. נסו שוב.';

  @override
  String get sosShareMessage => 'שיתוף הודעת SOS';

  @override
  String get sosShareMessageTooltip => 'שיתוף הודעת העזרה שלך';

  @override
  String get sosSharePersonalPlan => 'שיתוף התוכנית האישית בעת משבר';

  @override
  String get sosDeliveryOptionsTitle => 'בחירת אפשרות שליחה';

  @override
  String get sosDeliveryChooseApp => 'בחירת אפליקציה';

  @override
  String get sosDeliverySendToContact => 'שליחה לאיש קשר אישי';

  @override
  String get sosDeliveryOpenMapApp => 'פתיחה באפליקציית מפות';

  @override
  String get sosDeliveryContactPickerTitle => 'בחירת איש קשר אישי';

  @override
  String get sosDeliveryNoContactsMessage =>
      'אין אנשי קשר אישיים. הוסיפו איש קשר כדי לשלוח אליו הודעת SOS ישירות.';

  @override
  String get sosDeliveryContactsNeedAttention =>
      'יש לעדכן את אנשי הקשר השמורים לפני שניתן להשתמש בהם לשליחת SOS.';

  @override
  String sosDeliveryMethodTitle(String contact) {
    return 'בחרו כיצד לשלוח אל $contact';
  }

  @override
  String get sosDeliverySms => 'הודעת טקסט (SMS)';

  @override
  String get sosDeliveryWhatsAppInternationalNumber =>
      'כדי לשלוח ב-WhatsApp, בחרו קידומת מדינה והזינו את מספר הטלפון המלא.';

  @override
  String get contactPhoneCountryCodeHint =>
      'בחרו קידומת מדינה; היא תישמר עם מספר הטלפון המקומי.';

  @override
  String get sosDeliveryEditContacts => 'עריכת אנשי קשר';

  @override
  String phonePageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male':
            'אתה לא לבד! אם אתה עכשיו במצוקה נא פנה לאחד הגורמים הרשומים פה',
        'female':
            'את לא לבד! אם את עכשיו במצוקה נא פנה לאחד הגורמים הרשומים פה',
        'other':
            'הנך לא לבד! אם הנך עכשיו במצוקה נא פנה לאחד הגורמים הרשומים פה',
      },
    );
    return '$_temp0';
  }

  @override
  String get whatsApp => 'ווצאפ';

  @override
  String get thanks => 'תודה';

  @override
  String get trait => 'מעלה';

  @override
  String get link => 'קישור לאתר';

  @override
  String get gallery => 'גלריה';

  @override
  String get camera => 'מצלמה';

  @override
  String addImageButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הוספת תמונה',
        'female': 'הוספת תמונה',
        'other': 'הוספת תמונה',
      },
    );
    return '$_temp0';
  }

  @override
  String addImageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מהיכן להוסיף את התמונה?',
        'female': 'מהיכן להוסיף את התמונה?',
        'other': 'מהיכן להוסיף את התמונה?',
      },
    );
    return '$_temp0';
  }

  @override
  String feelGoodTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תמונות מעודדות ומחזקות',
        'female': 'תמונות מעודדות ומחזקות',
        'other': 'תמונות מעודדות ומחזקות',
      },
    );
    return '$_temp0';
  }

  @override
  String feelGoodSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מומלץ להוסיף תמונות מעודדות, מחזקות ומשמחות. תמונות מעוררות חיוך של משפחה, חברים וחברות, תחביבים, טיולים מוצלחים ועוד.',
        'female': 'מומלץ להוסיף תמונות מעודדות, מחזקות ומשמחות. תמונות מעוררות חיוך של משפחה, חברים וחברות, תחביבים, טיולים מוצלחים ועוד.',
        'other': 'מומלץ להוסיף תמונות מעודדות, מחזקות ומשמחות. תמונות מעוררות חיוך של משפחה, חברים וחברות, תחביבים, טיולים מוצלחים ועוד.',
      },
    );
    return '$_temp0';
  }

  @override
  String get male => 'אתה';

  @override
  String get notWillingToSay => 'אחר';

  @override
  String get noPermissionAllowedText => 'הרשאה לא ניתנה';

  @override
  String get female => 'את';

  @override
  String get nonBinary => 'לשון מעורבת';

  @override
  String showAll(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ראה הכל',
        'female': 'ראי הכל',
        'other': 'ראה.י הכל',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationPageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הוסף תזכורת לשימוש ב Living Positively',
        'female': 'הוספי תזכורת לשימוש ב Living Positively',
        'other': 'להוספת תזכורת לשימוש ב Living Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationSetTimeText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'קבע תזכורת לזמן שנבחר',
        'female': 'קבעי תזכורת לזמן שנבחר',
        'other': 'לקביעת תזכורת לזמן שנבחר',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationShowExampleNotification(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הצג תזכורת לדוגמא',
        'female': 'הצגי תזכורת לדוגמא',
        'other': 'להצגת תזכורת לדוגמא',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationCancelNotification(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לביטול תזכורת נוכחית',
        'female': 'לביטול תזכורת נוכחית',
        'other': 'לביטול תזכורת נוכחית',
      },
    );
    return '$_temp0';
  }

  @override
  String finishedDownloading(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הקובץ שלך ירד',
        'female': 'הקובץ שלך ירד',
        'other': 'הקובץ שלך ירד',
      },
    );
    return '$_temp0';
  }

  @override
  String downloadFailed(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ההורדה נכשלה',
        'female': 'ההורדה נכשלה',
        'other': 'ההורדה נכשלה',
      },
    );
    return '$_temp0';
  }

  @override
  String selectLanguage(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'בחר שפה',
        'female': 'בחרי שפה',
        'other': 'בחר.י שפה',
      },
    );
    return '$_temp0';
  }

  @override
  String get validateEmpty => 'השדה אינו יכול להיות ריק';

  @override
  String get moreVideos => 'סרטונים נוספים';

  @override
  String get noVideosAvailableForLocale => 'אין סרטונים זמינים בשפה שבחרת.';

  @override
  String get confirmResetTitle => 'האם את/ה בטוח/ה?';

  @override
  String get shareRoutineMessage =>
      'הנה התוכנית האישית שלי שנועדה לעזור לשמור עלי. שלחתי לך זאת כי מבחינתי גם לך יש חלק בה. מקווה שזה מתאים לך .אעריך מאוד את הסכמתך לקחת בה חלק בעת הצורך. בהרבה תודה מראש ומצפה לתשובתך.';

  @override
  String get shareOptions => 'אפשרויות שיתוף';

  @override
  String get shareFile => 'שיתוף קובץ של התוכנית האישית';

  @override
  String get shareRoutine => 'שיתוף הודעה כדי לערב תומכים';

  @override
  String get shareEmergency => 'שיתוף הודעה במקרה של משבר';

  @override
  String get shareEmergencyMessage =>
      'אני במצב לא טוב ויש לי צורך בעזרה. אשמח לעזרתך בהפעלת התוכנית האישית שלי. בתודה מראש.';

  @override
  String get informationCollectionDisclaimer =>
      'מידע שנאסף\n\nהאפליקציה אוספת נתונים אנונימיים בלבד, לצורכי ניתוח סטטיסטי ושיפור השירות. נתונים אלה אינם מאפשרים לזהות משתמש מסוים. בין היתר, אנו עשויים לאסוף:\n•נתוני שימוש כלליים באפליקציה (כגון דפים שנצפו, תדירות שימוש).\n• מידע טכני על סוג המכשיר והמערכת (Device type, OS version).\n• נתוני מיקום אנונימיים – נאספים אך ורק לצורכי ניתוח מגמות ושימושים, ללא שיוך למשתמש מזוהה.';

  @override
  String get addingContactDisclaimer =>
      'אנחנו לא שומרים את אנשי הקשר, הם לשימושך האישי.';

  @override
  String notifyOnscheduledNotification(Object time) {
    return 'תזכורת נקבעה לשעה $time';
  }

  @override
  String newTraitOrThanks(Object item) {
    return '$item חדשה';
  }

  @override
  String todoListName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודו ליסט',
        'female': 'תודו ליסט',
        'other': 'תודו ליסט',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מה יעזור לי כעת, גם צעדים קטנים זאת התקדמות',
        'female': 'מה יעזור לי כעת, גם צעדים קטנים זאת התקדמות',
        'other': 'מה יעזור לי כעת, גם צעדים קטנים זאת התקדמות',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יש בי חוזקות',
        'female': 'יש בי חוזקות',
        'other': 'יש בי חוזקות',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'בעבר כבר התמודדתי עם אתגרים',
        'female': 'בעבר כבר התמודדתי עם אתגרים',
        'other': 'בעבר כבר התמודדתי עם אתגרים',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מצב הרוח משתנה כמו מזג האוויר שאינו קבוע',
        'female': 'מצב הרוח משתנה כמו מזג האוויר שאינו קבוע',
        'other': 'מצב הרוח משתנה כמו מזג האוויר שאינו קבוע',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'רגשות חולפים ומשתנים',
        'female': 'רגשות חולפים ומשתנים',
        'other': 'רגשות חולפים ומשתנים',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני מסוגל',
        'female': 'אני מסוגלת',
        'other': 'אני מסוגל.ת',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יש לי כוחות',
        'female': 'יש לי כוחות',
        'other': 'יש לי כוחות',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני לומד להירגע',
        'female': 'אני לומדת להירגע',
        'other': 'אני לומד.ת להירגע',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אחרי הירידות באות העליות',
        'female': 'אחרי הירידות באות העליות',
        'other': 'אחרי הירידות באות העליות',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'זה בסדר לבכות',
        'female': 'זה בסדר לבכות',
        'other': 'זה בסדר לבכות',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה על היש',
        'female': 'תודה על היש',
        'other': 'תודה על היש',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'קח רגע לחייך',
        'female': 'קחי רגע לחייך',
        'other': 'קח/י רגע לחייך',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לזכור לנשום',
        'female': 'לזכור לנשום',
        'other': 'לזכור לנשום',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שגרה מייצרת יציבות',
        'female': 'שגרה מייצרת יציבות',
        'other': 'שגרה מייצרת יציבות',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תנועה מוציאה מיקפאון',
        'female': 'תנועה מוציאה מיקפאון',
        'other': 'תנועה מוציאה מיקפאון',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'זה בסדר לבקש עזרה',
        'female': 'זה בסדר לבקש עזרה',
        'other': 'זה בסדר לבקש עזרה',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'זה בסדר לא להיות בסדר',
        'female': 'זה בסדר לא להיות בסדר',
        'other': 'זה בסדר לא להיות בסדר',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שמור על הקצב שנכון לך',
        'female': 'שמרי על הקצב שנכון לך',
        'other': 'שמור/י על הקצב שנכון לך',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מה נותן לך כוח להמשיך?',
        'female': 'מה נותן לך כוח להמשיך?',
        'other': 'מה נותן לך כוח להמשיך?',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יכול להתמודד',
        'female': 'אני יכולה להתמודד',
        'other': 'אני יכול/ה להתמודד',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יכול להרגיע את הגוף והנפש שלי',
        'female': 'אני יכולה להרגיע את הגוף והנפש שלי',
        'other': 'אני יכול/ה להרגיע את הגוף והנפש שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יש לי חמלה עצמית',
        'female': 'יש לי חמלה עצמית',
        'other': 'יש לי חמלה עצמית',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני חזק ומסוגל',
        'female': 'אני חזקה ומסוגלת',
        'other': 'אני חזק/ה ומסוגל/ת',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני לומד לקבל את עצמי',
        'female': 'אני לומדת לקבל את עצמי',
        'other': 'אני לומד/ת לקבל את עצמי',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני מקבל את עצמי כמו שאני',
        'female': 'אני מקבלת את עצמי כמו שאני',
        'other': 'אני מקבל/ת את עצמי כמו שאני',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני לומד להבחין באיכויות שלי',
        'female': 'אני לומדת להבחין באיכויות שלי',
        'other': 'אני לומד/ת להבחין באיכויות שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני מכיר ברגשותיי ונותן להם לחלוף',
        'female': 'אני מכירה ברגשותיי ונותנת להם לחלוף',
        'other': 'אני מכיר/ה ברגשותיי ונותן/ת להם לחלוף',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'רגשות משתנים באופן טבעי',
        'female': 'רגשות משתנים באופן טבעי',
        'other': 'רגשות משתנים באופן טבעי',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'דיבור עצמי חיובי מוביל לביטחון עצמי',
        'female': 'דיבור עצמי חיובי מוביל לביטחון עצמי',
        'other': 'דיבור עצמי חיובי מוביל לביטחון עצמי',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תרגול יום יומי מביא לשיפור',
        'female': 'תרגול יום יומי מביא לשיפור',
        'other': 'תרגול יום יומי מביא לשיפור',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אתה לא לבד',
        'female': 'את לא לבד',
        'other': 'את/ה לא לבד',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אימון יום יומי משפר את מצב הרוח, שווה להמשיך!',
        'female': 'אימון יום יומי משפר את מצב הרוח, שווה להמשיך!',
        'other': 'אימון יום יומי משפר את מצב הרוח, שווה להמשיך!',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני בעל ערך',
        'female': 'אני בעלת ערך',
        'other': 'אני בעל/ת ערך',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני מאמין ביכולות שלי',
        'female': 'אני מאמינה ביכולות שלי',
        'other': 'אני מאמין/ה ביכולות שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo34(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני שווה',
        'female': 'אני שווה',
        'other': 'אני שווה',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo35(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני עובד על להרגיש טוב יותר',
        'female': 'אני עובדת על להרגיש טוב יותר',
        'other': 'אני עובד/ת על להרגיש טוב יותר',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo36(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'החיים שווים את זה',
        'female': 'החיים שווים את זה',
        'other': 'החיים שווים את זה',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo37(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מחקרים מראים שהמחשבות משפיעות על הרגשות',
        'female': 'מחקרים מראים שהמחשבות משפיעות על הרגשות',
        'other': 'מחקרים מראים שהמחשבות משפיעות על הרגשות',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo38(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מגיע לי לשמוח',
        'female': 'מגיע לי לשמוח',
        'other': 'מגיע לי לשמוח',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo39(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יכול ואני אצליח',
        'female': 'אני יכולה ואני אצליח',
        'other': 'אני יכול/ה ואני אצליח',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo40(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אתה נהדר פשוט כמו שאתה',
        'female': 'את נהדרת פשוט כמו שאת',
        'other': 'אתה/את נהדר/ה פשוט כמו שאתה/את',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה שיש לי רגעים קלים יותר',
        'female': 'תודה שיש לי רגעים קלים יותר',
        'other': 'תודה שיש לי רגעים קלים יותר',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה על ארוחה טובה',
        'female': 'תודה על ארוחה טובה',
        'other': 'תודה על ארוחה טובה',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה שהצלחתי להתאמן',
        'female': 'תודה שהצלחתי להתאמן',
        'other': 'תודה שהצלחתי להתאמן',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה על שיחה טובה',
        'female': 'תודה על שיחה טובה',
        'other': 'תודה על שיחה טובה',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה שישנתי טוב',
        'female': 'תודה שישנתי טוב',
        'other': 'תודה שישנתי טוב',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה שהצלחתי',
        'female': 'תודה שהצלחתי',
        'other': 'תודה שהצלחתי',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה על בילוי עם',
        'female': 'תודה על בילוי עם',
        'other': 'תודה על בילוי עם',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה על מזג האוויר',
        'female': 'תודה על מזג האוויר',
        'other': 'תודה על מזג האוויר',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה שיש לי בית',
        'female': 'תודה שיש לי בית',
        'other': 'תודה שיש לי בית',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה על בריאות טובה',
        'female': 'תודה על בריאות טובה',
        'other': 'תודה על בריאות טובה',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה על משפחה',
        'female': 'תודה על משפחה',
        'other': 'תודה על משפחה',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תודה על חברים',
        'female': 'תודה על חברות',
        'other': 'תודה על חברים',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יודע לבקש עזרה',
        'female': 'אני יודעת לבקש עזרה',
        'other': 'אני יודע/ת לבקש עזרה',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני חברותי',
        'female': 'אני חברתית',
        'other': 'אני חברותי/ת',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני חבר טוב',
        'female': 'אני חברה טובה',
        'other': 'אני חבר/ה טוב/ה',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני מוכן להשקיע',
        'female': 'אני מוכנה להשקיע',
        'other': 'אני מוכנ/ה להשקיע',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יצירתי',
        'female': 'אני יצירתית',
        'other': 'אני יצירתי/ת',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני מסוגל',
        'female': 'אני מסוגלת',
        'other': 'אני מסוגל/ת',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יש לי כוחות',
        'female': 'יש לי כוחות',
        'other': 'יש לי כוחות',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יודע לנהוג',
        'female': 'אני יודעת לנהוג',
        'other': 'אני יודע/ת לנהוג',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני פתוח להתנסויות',
        'female': 'אני פתוחה להתנסויות',
        'other': 'אני פתוח/ה להתנסויות',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יש לי כוח התמדה וסבל',
        'female': 'יש לי כוח התמדה וסבל',
        'other': 'יש לי כוח התמדה וסבל',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני סבלני',
        'female': 'אני סבלנית',
        'other': 'אני סבלני/ת',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני ספורטיבי',
        'female': 'אני ספורטיבית',
        'other': 'אני ספורטיבי/ת',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני מסוגל',
        'female': 'אני מסוגלת',
        'other': 'אני מסוגל/ת',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני טוב בארגון',
        'female': 'אני טובה בארגון',
        'other': 'אני טוב/ה בארגון',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יודע לנגן',
        'female': 'אני יודעת לנגן',
        'other': 'אני יודע/ת לנגן',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יודע לבשל',
        'female': 'אני יודעת לבשל',
        'other': 'אני יודע/ת לבשל',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני אבא טוב',
        'female': 'אני אמא טובה',
        'other': 'אני הורה טוב',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני חזק',
        'female': 'אני חזקה',
        'other': 'אני חזק/ה',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני חכם',
        'female': 'אני חכמה',
        'other': 'אני חכם/ה',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני יפה',
        'female': 'אני יפה',
        'other': 'אני יפה',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אני מצחיק',
        'female': 'אני מצחיקה',
        'other': 'אני מצחיק/ה',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'צפייה בחדשות',
        'female': 'צפייה בחדשות',
        'other': 'צפייה בחדשות',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מתח עם הקרובים לי',
        'female': 'מתח עם הקרובים לי',
        'other': 'מתח עם הקרובים לי',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ריבים או וויכוחים מרובים',
        'female': 'ריבים או וויכוחים מרובים',
        'other': 'ריבים או וויכוחים מרובים',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'בעבר כבר התמודדתי עם אתגרים',
        'female': 'בעבר כבר התמודדתי עם אתגרים',
        'other': 'בעבר כבר התמודדתי עם אתגרים',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'עוול, אי צדק וחוסר הגינות',
        'female': 'עוול, אי צדק וחוסר הגינות',
        'other': 'עוול, אי צדק וחוסר הגינות',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חוסר תעסוקה',
        'female': 'חוסר תעסוקה',
        'other': 'חוסר תעסוקה',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אובדן',
        'female': 'אובדן',
        'other': 'אובדן',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'פיטורין, אבטלה',
        'female': 'פיטורין, אבטלה',
        'other': 'פיטורין, אבטלה',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'עומס יתר',
        'female': 'עומס יתר',
        'other': 'עומס יתר',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תחושה של מחסור כלכלי',
        'female': 'תחושה של מחסור כלכלי',
        'other': 'תחושה של מחסור כלכלי',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לחץ, ריבוי משימות',
        'female': 'לחץ, ריבוי משימות',
        'other': 'לחץ, ריבוי משימות',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'דברים לא גמורים',
        'female': 'דברים לא גמורים',
        'other': 'דברים לא גמורים',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תזונה לא סדירה',
        'female': 'תזונה לא סדירה',
        'other': 'תזונה לא סדירה',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מלחמה',
        'female': 'מלחמה',
        'other': 'מלחמה',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'סגר',
        'female': 'סגר',
        'other': 'סגר',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מחסור בשינה',
        'female': 'מחסור בשינה',
        'other': 'מחסור בשינה',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מוות של קרובים',
        'female': 'מוות של קרובים',
        'other': 'מוות של קרובים',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אובדן של יציבות ושגרה',
        'female': 'אובדן של יציבות ושגרה',
        'other': 'אובדן של יציבות ושגרה',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'כשאין לי זמן להוציא אנרגיה ואגרסיות',
        'female': 'כשאין לי זמן להוציא אנרגיה ואגרסיות',
        'other': 'כשאין לי זמן להוציא אנרגיה ואגרסיות',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'עומס גירויים, חוסר וודאות ומעברים',
        'female': 'עומס גירויים, חוסר וודאות ומעברים',
        'other': 'עומס גירויים, חוסר וודאות ומעברים',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיעזרו לי עם פרוייקטים משותפים שנותנים משמעות',
        'female': 'שיעזרו לי עם פרוייקטים משותפים שנותנים משמעות',
        'other': 'שיעזרו לי עם פרוייקטים משותפים שנותנים משמעות',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לברר מה קורה איתי ולחשוב איתי על דרך ההתמודדות',
        'female': 'לברר מה קורה איתי ולחשוב איתי על דרך ההתמודדות',
        'other': 'לברר מה קורה איתי ולחשוב איתי על דרך ההתמודדות',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיזמינו אותי לעשייה משותפת',
        'female': 'שיזמינו אותי לעשייה משותפת',
        'other': 'שיזמינו אותי לעשייה משותפת',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיבקרו אותי',
        'female': 'שיבקרו אותי',
        'other': 'שיבקרו אותי',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיזמינו אותי לנגינה או משחק',
        'female': 'שיזמינו אותי לנגינה או משחק',
        'other': 'שיזמינו אותי לנגינה או משחק',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיזמינו אותי לפעילות משותפת',
        'female': 'שיזמינו אותי לפעילות משותפת',
        'other': 'שיזמינו אותי לפעילות משותפת',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיעודדו אותי לישון מספיק',
        'female': 'שיעודדו אותי לישון מספיק',
        'other': 'שיעודדו אותי לישון מספיק',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לא להישאר לבד',
        'female': 'לא להישאר לבד',
        'other': 'לא להישאר לבד',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיזמינו אותי לארוחה',
        'female': 'שיזמינו אותי לארוחה',
        'other': 'שיזמינו אותי לארוחה',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לקבל אוכל מזין',
        'female': 'לקבל אוכל מזין',
        'other': 'לקבל אוכל מזין',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לבקש ממישהו שאני סומך עליו להישאר איתי',
        'female': 'לבקש ממישהו שאני סומכת עליו להישאר איתי',
        'other': 'לבקש ממישהו שאני סומך.ת עליו להישאר איתי',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיזמינו אותי להליכה או טיול או לפעילות גופנית',
        'female': 'שיזמינו אותי להליכה או טיול או לפעילות גופנית',
        'other': 'שיזמינו אותי להליכה או טיול או לפעילות גופנית',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להימנע ממקומות שגורמים לי להרגיש לא בטוח',
        'female': 'להימנע ממקומות שגורמים לי להרגיש לא בטוחה',
        'other': 'להימנע ממקומות שגורמים לי להרגיש לא בטוח',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להשאיר אצלי כמות קטנה בלבד של התרופות שלי',
        'female': 'להשאיר אצלי כמות קטנה בלבד של התרופות שלי',
        'other': 'להשאיר אצלי כמות קטנה בלבד של התרופות שלי',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ואת השאר להפקיד בידי מישהו שאני סומך עליו',
        'female': 'ואת השאר להפקיד בידי מישהו שאני סומכת עליו',
        'other': 'ואת השאר להפקיד בידי מישהו שאני סומך/ת עליו/ה',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male':
            'לבקש ממישהו אחר להרחיק ממני דברים שעלולים לשמש אותי לפגוע בעצמי',
        'female':
            'לבקש ממישהי אחרת להרחיק ממני דברים שעלולים לשמש אותי לפגוע בעצמי',
        'other':
            'לבקש ממישהו אחר להרחיק ממני דברים שעלולים לשמש אותי לפגוע בעצמי',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שישאלו אותי',
        'female': 'שישאלו אותי',
        'other': 'שישאלו אותי',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הרחקת הנשק האישי או הפקדתו',
        'female': 'הרחקת הנשק האישי או הפקדתו',
        'other': 'הרחקת הנשק האישי או הפקדתו',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אחסון תרופות בקופסא ננעלת',
        'female': 'אחסון תרופות בקופסא ננעלת',
        'other': 'אחסון תרופות בקופסא ננעלת',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'בחירת מי שישמור עבורך על התרופות',
        'female': 'בחירת מי שישמור עבורך על התרופות',
        'other': 'בחירת מי שישמור עבורך על התרופות',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שיישארו איתי, ולא אהיה לבד',
        'female': 'שיישארו איתי, ולא אהיה לבד',
        'other': 'שיישארו איתי, ולא אהיה לבד',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מיינדפולנס',
        'female': 'מיינדפולנס',
        'other': 'מיינדפולנס',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'זמן זוגי/חברתי קבוע בשבוע',
        'female': 'זמן זוגי/חברתי קבוע בשבוע',
        'other': 'זמן זוגי/חברתי קבוע בשבוע',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'רשימת חוזקות ומעלות',
        'female': 'רשימת חוזקות ומעלות',
        'other': 'רשימת חוזקות ומעלות',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יומן הכרת תודה',
        'female': 'יומן הכרת תודה',
        'other': 'יומן הכרת תודה',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להגיד מתי יש לי יכולת להקשיב',
        'female': 'להגיד מתי יש לי יכולת להקשיב',
        'other': 'להגיד מתי יש לי יכולת להקשיב',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להאט ולהשתדל לא להעמיס עלי יותר מידי',
        'female': 'להאט ולהשתדל לא להעמיס עלי יותר מידי',
        'other': 'להאט ולהשתדל לא להעמיס עלי יותר מידי',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להתנתק ממשימות היום יום וממסכים',
        'female': 'להתנתק ממשימות היום יום וממסכים',
        'other': 'להתנתק ממשימות היום יום וממסכים',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לראות אור שמש',
        'female': 'לראות אור שמש',
        'other': 'לראות אור שמש',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לצאת לטבע',
        'female': 'לצאת לטבע',
        'other': 'לצאת לטבע',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מנוחה',
        'female': 'מנוחה',
        'other': 'מנוחה',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'זמן שקט לעצמי',
        'female': 'זמן שקט לעצמי',
        'other': 'זמן שקט לעצמי',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לצחצח שיניים כדי לקבל טעם רענן בפה',
        'female': 'לצחצח שיניים כדי לקבל טעם רענן בפה',
        'other': 'לצחצח שיניים כדי לקבל טעם רענן בפה',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'או לקחת מסטיק',
        'female': 'או לקחת מסטיק',
        'other': 'או לקחת מסטיק',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לקבל חיבוק ממישהו שאני סומך עליו',
        'female': 'לקבל חיבוק ממישהי שאני סומכת עליה',
        'other': 'לקבל חיבוק ממישהו/מישהי שאני סומך/ת עליהם',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לומר לעצמי: \'אני חשוב\'',
        'female': 'לומר לעצמי: \'אני חשובה\'',
        'other': 'לומר לעצמי: \'אני חשוב.ה\'',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יש אנשים שאוהבים אותי',
        'female': 'יש אנשים שאוהבות אותי',
        'other': 'יש אנשים שאוהבים אותי',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'להתמקד בנשימה / בתחושות הגופניות',
        'female': 'להתמקד בנשימה / בתחושות הגופניות',
        'other': 'להתמקד בנשימה / בתחושות הגופניות',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male':
            'לקחת הפסקה על ידי שינוי המיקום שלי (למשל, לעבור לחדר אחר בבית)',
        'female':
            'לקחת הפסקה על ידי שינוי המיקום שלי (למשל, לעבור לחדר אחר בבית)',
        'other':
            'לקחת הפסקה על ידי שינוי המיקום שלי (למשל, לעבור לחדר אחר בבית)',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לצאת להליכה קצרה בחוץ',
        'female': 'לצאת להליכה קצרה בחוץ',
        'other': 'לצאת להליכה קצרה בחוץ',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לצאת לנשום קצת אוויר צח (מחוץ לבית או אפילו מהמרפסת)',
        'female': 'לצאת לנשום קצת אוויר צח (מחוץ לבית או אפילו מהמרפסת)',
        'other': 'לצאת לנשום קצת אוויר צח (מחוץ לבית או אפילו מהמרפסת)',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לצפות בקליפים',
        'female': 'לצפות בקליפים',
        'other': 'לצפות בקליפים',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מחשבות אובדניות',
        'female': 'מחשבות אובדניות',
        'other': 'מחשבות אובדניות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ביטחון עצמי נמוך',
        'female': 'ביטחון עצמי נמוך',
        'other': 'ביטחון עצמי נמוך',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תחושה שלא אכפת ממני',
        'female': 'תחושה שלא אכפת ממני',
        'other': 'תחושה שלא אכפת ממני',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'רצון להתחפר ולהתחבא או להיעלם',
        'female': 'רצון להתחפר ולהתחבא או להיעלם',
        'other': 'רצון להתחפר ולהתחבא או להיעלם',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'עייפות קשה',
        'female': 'עייפות קשה',
        'other': 'עייפות קשה',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ירידה בתפקוד',
        'female': 'ירידה בתפקוד',
        'other': 'ירידה בתפקוד',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חוסר או ירידה בכוחות',
        'female': 'חוסר או ירידה בכוחות',
        'other': 'חוסר או ירידה בכוחות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חרדות',
        'female': 'חרדות',
        'other': 'חרדות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מיניות מופחתת',
        'female': 'מיניות מופחתת',
        'other': 'מיניות מופחתת',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אפאטיות או אדישות',
        'female': 'אפאטיות או אדישות',
        'other': 'אפאטיות או אדישות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'רגישות יתר',
        'female': 'רגישות יתר',
        'other': 'רגישות יתר',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'האשמה עצמית',
        'female': 'האשמה עצמית',
        'other': 'האשמה עצמית',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'פזרנות והעלאת מינון הקניות',
        'female': 'פזרנות והעלאת מינון הקניות',
        'other': 'פזרנות והעלאת מינון הקניות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הזנחה עצמית',
        'female': 'הזנחה עצמית',
        'other': 'הזנחה עצמית',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ביטחון יתר',
        'female': 'ביטחון יתר',
        'other': 'ביטחון יתר',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'לעשות את המינימום של המינימום - וגם זה במאמץ רב',
        'female': 'לעשות את המינימום של המינימום - וגם זה במאמץ רב',
        'other': 'לעשות את המינימום של המינימום - וגם זה במאמץ רב',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תפקוד ירוד',
        'female': 'תפקוד ירוד',
        'other': 'תפקוד ירוד',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מוח רץ',
        'female': 'מוח רץ',
        'other': 'מוח רץ',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מחשבות מתרוצצות ומהירות',
        'female': 'מחשבות מתרוצצות ומהירות',
        'other': 'מחשבות מתרוצצות ומהירות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חוסר ביטחון',
        'female': 'חוסר ביטחון',
        'other': 'חוסר ביטחון',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הססנות',
        'female': 'הססנות',
        'other': 'הססנות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מחשבות איטיות ומבולבלות',
        'female': 'מחשבות איטיות ומבולבלות',
        'other': 'מחשבות איטיות ומבולבלות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מוחצנות מוגברת',
        'female': 'מוחצנות מוגברת',
        'other': 'מוחצנות מוגברת',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'השתבללות',
        'female': 'השתבללות',
        'other': 'השתבללות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'התכנסות',
        'female': 'התכנסות',
        'other': 'התכנסות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הסתגרות',
        'female': 'הסתגרות',
        'other': 'הסתגרות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מילוי כל חלל הזמן',
        'female': 'מילוי כל חלל הזמן',
        'other': 'מילוי כל חלל הזמן',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חשש מזמן לבד',
        'female': 'חשש מזמן לבד',
        'other': 'חשש מזמן לבד',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חשש מריק',
        'female': 'חשש מריק',
        'other': 'חשש מריק',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שימוש רב במדיות שונות',
        'female': 'שימוש רב במדיות שונות',
        'other': 'שימוש רב במדיות שונות',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'יותר כאבי ראש',
        'female': 'יותר כאבי ראש',
        'other': 'יותר כאבי ראש',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'תיאבון יתר',
        'female': 'תיאבון יתר',
        'other': 'תיאבון יתר',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שינה לא סדירה',
        'female': 'שינה לא סדירה',
        'other': 'שינה לא סדירה',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'נדודי שינה או שינה מעוטה',
        'female': 'נדודי שינה או שינה מעוטה',
        'other': 'נדודי שינה או שינה מעוטה',
      },
    );
    return '$_temp0';
  }

  @override
  String get aboutPage1 =>
      'Living Positively היא פלטפורמה לחיזוק החוסן הנפשי, להתמודדות עם מצבי משבר אובדניים, לעידוד ניהול עצמי, ליצירת רשת תמיכה אישית וחיים איכותיים וטובים יותר. מבית היוצר של עמותת קלאבהאוס עמית. \n\nבאפליקציה זו נעשה שימוש בכלים מעולם הפסיכולוגיה החיובית, ניהול מחלה והחלמה וחקר מניעת האובדנות.\n\nהתוכנית האישית משלבת את תוכנית המנע להישנות (Relapse Prevention Plan) מקורס IMR ניהול מחלה והחלמה (Illness Management and Recovery) יחד עם תוכנית הביטחון (Safety Plan) של סטנלי ובראון.\n\nהמושג \"תודו ליסט\" ניתן לנו ע\"י  ד\"ר שירלי יובל יאיר, עבור יומן התודה ומפורסם כאן  באישורה.\n\nהמוצר בבנייה משותפת והפרייה הדדית עם החממה החברתית של הטכניון בעזרת צוות הפיתוח ';

  @override
  String get aboutPage2 =>
      'האפליקציה נועדה לשימוש אישי למטרות שיפור החוסן הנפשי וקבלת תמיכה ועזרה בעת הצורך במצבי משבר.\n\nהאפליקציה אינה יכולה, ואינה מיועדת, להחליף גורמים מקצועיים בתחום בריאות הנפש. היא לא מחליפה אבחון מקצועי ולא טיפול פסיכותרפי. מטרת הכלים המשולבים בה היא לסייע לך ולסביבה לשפר את איכות החיים ולתמוך בעת משבר.\n\nניתן להשתמש באפליקציה לצורך עזרה עצמית, ו/או לשלב אותה כחלק מתהליך טיפולי מול גורם מקצועי. אם יש לך צורך באבחון או בטיפול אישי, חשוב להתייעץ עם גורם טיפולי מקצועי. השימוש באפליקציה הינו באחריותך האישית.\n\nלתשומת ליבך הנתונים האישיים שלך באפליקציה נשמרים במכשיר הטלפון רק עבורך! האפליקציה אינה אוספת או מעבירה מידע אישי, ולעולם לא ייעשה בו שימוש. לך האפשרות להחליט במה לשתף מתוכה, למשל את התוכנית האישית שמומלץ לשתף עם הסביבה החברתית הקרובה ו/או גורמים טיפוליים. אם אינך מסכימ/ה עם תנאי השימוש נא להסיר את האפליקציה.';

  @override
  String get aboutTitle1 => 'אודות ותודות';

  @override
  String get aboutTitle2 => 'תנאי שימוש ופרטיות';

  @override
  String aboutVersionLabel(String version) {
    return 'גרסת האפליקציה Living Positively: $version';
  }

  @override
  String locationSelect(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'אנא בחר את  מיקומך:',
        'female': 'אנא בחרי את מיקומך:',
        'other': 'אנא בחר.י את מיקומך:',
      },
    );
    return '$_temp0';
  }

  @override
  String get disclaimerText =>
      'האפליקציה נועדה לשימוש אישי למטרות שיפור החוסן הנפשי וקבלת תמיכה ועזרה בעת הצורך במצבי משבר.\n\nהאפליקציה אינה יכולה, ואינה מיועדת, להחליף גורמים מקצועיים בתחום בריאות הנפש. היא לא מחליפה אבחון מקצועי ולא טיפול פסיכותרפי. מטרת הכלים המשולבים בה היא לסייע לך ולסביבה לשפר את איכות החיים ולתמוך בעת משבר.\n\nניתן להשתמש באפליקציה לצורך עזרה עצמית, ו/או לשלב אותה כחלק מתהליך טיפולי מול גורם מקצועי. אם יש לך צורך באבחון או בטיפול אישי, חשוב להתייעץ עם גורם טיפולי מקצועי. השימוש באפליקציה הינו באחריותך האישית.\n\nלתשומת ליבך: הנתונים האישיים שלך באפליקציה נשמרים במכשיר הטלפון רק עבורך! האפליקציה אינה אוספת או מעבירה מידע אישי, ולעולם לא ייעשה בו שימוש. לך האפשרות להחליט במה לשתף מתוכה, למשל את התוכנית האישית שמומלץ לשתף עם הסביבה החברתית הקרובה ו/או גורמים טיפוליים.\n\nאם אינך מסכימ/ה עם תנאי השימוש נא להסיר את האפליקציה, במידה והנ\"ל מוסכם עליך נא ללחוץ על כפתור \"אישור\"';

  @override
  String get shareButtonText => 'שיתוף';

  @override
  String get contactUs => 'יצירת קשר';

  @override
  String get shareAppMessage =>
      'הנה אפליקציית LP(Living Positively) שאני עושה בה שימוש ומומלצת, אולי תהיה לעזר גם עבורך.';

  @override
  String locationDisclaimer(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'האפליקציה משתמשת במיקום שלך אך ורק כדי להתאים את מספרי החירום למיקומך.',
        'female': 'האפליקציה משתמשת במיקום שלך אך ורק כדי להתאים את מספרי החירום למיקומך.',
        'other': 'האפליקציה משתמשת במיקום שלך אך ורק כדי להתאים את מספרי החירום למיקומך.',
      },
    );
    return '$_temp0';
  }

  @override
  String callFailedMessage(String number) {
    return 'לא ניתן לחייג את $number';
  }

  @override
  String get couldNotOpenApp => 'לא ניתן לפתוח את האפליקציה';

  @override
  String get copyNumberAction => 'העתק מספר';

  @override
  String get numberCopiedToast => 'המספר הועתק';

  @override
  String emergencyCountryFallback(String country) {
    return 'מוצגים מספרי חירום ברירת מחדל ($country). ייתכן שלא יפעלו ממיקומך.';
  }

  @override
  String get menuTooltip => 'תפריט';

  @override
  String get addItemTooltip => 'הוספה';

  @override
  String get scrollToBottomTooltip => 'גלילה לסוף הרשימה';

  @override
  String get downloadPlanTooltip => 'הורדת התוכנית';

  @override
  String get sharePlanTooltip => 'שיתוף התוכנית';

  @override
  String get refreshPersonalPlanTooltip => 'רענון התוכנית האישית';

  @override
  String get refreshQuoteTooltip => 'ציטוט חדש';

  @override
  String get dismissQuoteTooltip => 'סגירת הציטוט';

  @override
  String callContactTooltip(String contact) {
    return 'התקשרות אל $contact';
  }

  @override
  String get editEntryTooltip => 'עריכת רשומה';

  @override
  String get deleteEntryTooltip => 'מחיקת רשומה';

  @override
  String get sosTooltip => 'SOS – אנשי קשר בשעת חירום';

  @override
  String get asyncLoadingLabel => 'טוען';

  @override
  String get asyncErrorMessage => 'משהו השתבש';

  @override
  String get asyncRetryButton => 'ניסיון חוזר';

  @override
  String get journalEmptyGuidance => 'הוסיפו רשומת תודה ראשונה כשתהיו מוכנים.';

  @override
  String get positiveEmptyGuidance => 'הוסיפו איכות אחת שתרצו לזכור היום.';

  @override
  String get confirmDeleteEntryTitle => 'למחוק את הרשומה?';

  @override
  String get confirmDeleteEntryMessage => 'אי אפשר לבטל את הפעולה הזו.';

  @override
  String get nameRequiredError => 'נא להזין שם.';

  @override
  String get contactNameRequiredError => 'נא להזין שם איש קשר.';

  @override
  String get contactPhoneRequiredError => 'נא להזין מספר טלפון.';

  @override
  String get contactPhoneInvalidError => 'נא להזין מספר שניתן לחייג אליו.';

  @override
  String get contactEditTooltip => 'עריכת איש קשר';

  @override
  String get contactSaveTooltip => 'שמירת איש קשר';

  @override
  String get contactCancelTooltip => 'ביטול עריכה';

  @override
  String get contactDeleteTooltip => 'מחיקת איש קשר';

  @override
  String get confirmDeleteContactTitle => 'למחוק את איש הקשר?';

  @override
  String get confirmDeleteContactMessage =>
      'הפרטים יוסרו מרשימת אנשי הקשר לשעת חירום.';

  @override
  String get quoteDismissedMessage => 'הציטוט נסגר.';

  @override
  String get quoteUndoAction => 'ביטול';

  @override
  String get quotesUnavailableMessage => 'אין ציטוט זמין כרגע.';

  @override
  String get wellnessTranscriptTitle => 'תמלול';

  @override
  String get wellnessVideoUnavailableMessage => 'הסרטון הזה אינו זמין כרגע.';

  @override
  String get wellnessVideoDataUnavailableMessage =>
      'לא ניתן להציג את הסרטונים כרגע.';

  @override
  String get disclaimerPageTitle => 'הצהרה';

  @override
  String get disclaimerSummary => 'קראו ואשרו את התנאים להמשך.';

  @override
  String get disclaimerPurposeTitle => 'מטרת האפליקציה';

  @override
  String get disclaimerInformationTitle => 'מידע ופרטיות';

  @override
  String get disclaimerConsentTitle => 'הסכמה';

  @override
  String get disclaimerConsentMessage =>
      'אם תנאי השימוש מקובלים עליך, יש ללחוץ על אישור כדי להמשיך.';

  @override
  String get phoneContactDisclaimerSummary =>
      'אנשי הקשר נשמרים לשימושכם האישי.';

  @override
  String get phoneContactDisclaimerMoreTooltip => 'מידע על שמירת אנשי קשר';

  @override
  String get feelGoodDeleteTitle => 'למחוק את התמונה?';

  @override
  String get feelGoodDeleteMessage => 'התמונה תוסר מאזור להרגיש טוב.';

  @override
  String get feelGoodBackTooltip => 'חזרה לתמונות';

  @override
  String get feelGoodRotateTooltip => 'סיבוב תמונה';

  @override
  String get feelGoodDownloadTooltip => 'הורדת תמונה';

  @override
  String get feelGoodDeleteTooltip => 'מחיקת תמונה';

  @override
  String get confirmDeletePlanAnswerTitle => 'למחוק את התשובה?';

  @override
  String get confirmDeletePlanAnswerMessage =>
      'התשובה תוסר מהתוכנית האישית שלך.';

  @override
  String get reminders => 'תזכורות';

  @override
  String get myPlan => 'התוכנית שלי';

  @override
  String get traitsListTitle => 'רשימת מעלות';

  @override
  String get gratitudeListTitle => 'יומן תודה';

  @override
  String get myPlanSubTitle => 'דברים שיעשו לי טוב עכשיו';

  @override
  String get warningSignsTitle => 'סימני האזהרה שלי';

  @override
  String get warningSignsSubTitle =>
      'אם מופיע סימן אזהרה, הפעל/י את תוכנית הבטיחות האישית שלך. מלא/י את סימני האזהרה שלך';

  @override
  String get addWarningSign => 'הוסף/י סימן אזהרה';

  @override
  String traitsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'הדברים הטובים שבי. תזכורת יומית לעצמי',
        'female': 'הדברים הטובים שבי. תזכורת יומית לעצמי',
        'other': 'הדברים הטובים שבי. תזכורת יומית לעצמי',
      },
    );
    return '$_temp0';
  }

  @override
  String gratitudeSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'על מה אני מודה היום',
        'female': 'על מה אני מודה היום',
        'other': 'על מה אני מודה היום',
      },
    );
    return '$_temp0';
  }

  @override
  String get ourSuggestion => 'ההצעה שלנו';

  @override
  String deepBreathSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'קח נשימה עמוקה',
        'female': 'קחי נשימה עמוקה',
        'other': 'קח/י נשימה עמוקה',
      },
    );
    return '$_temp0';
  }

  @override
  String stretchBodySuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'מתח את הגוף',
        'female': 'מתחי את הגוף',
        'other': 'מתח/י את הגוף',
      },
    );
    return '$_temp0';
  }

  @override
  String drinkWaterSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'שתה מים',
        'female': 'שתי מים',
        'other': 'שתה/י מים',
      },
    );
    return '$_temp0';
  }

  @override
  String shortBreakSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'צא להפסקה קצרה',
        'female': 'צאי להפסקה קצרה',
        'other': 'צא/י להפסקה קצרה',
      },
    );
    return '$_temp0';
  }

  @override
  String lookForwardSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'חייך והסתכל קדימה',
        'female': 'חייכי והסתכלי קדימה',
        'other': 'חייכ/י והסתכל/י קדימה',
      },
    );
    return '$_temp0';
  }

  @override
  String get notificationCustomMessageLabel =>
      'כתיבת הודעת תזכורת אישית (אופציונלי):';

  @override
  String get notificationCustomMessageHint => 'הזן הודעת תזכורת...';

  @override
  String get speechDictationAction => 'הכתבת טקסט';

  @override
  String get speechDictationDisclosureTitle => 'להשתמש בהכתבה קולית?';

  @override
  String get speechDictationDisclosureMessage =>
      'המכשיר או הדפדפן שלך עשויים לשלוח את הדיבור לשירות זיהוי דיבור לצורך עיבוד. אפליקציה זו אינה שומרת אודיו ואינה שולחת טקסט מוכתב לניתוח נתונים. ייתכן שמדיניות ספקי שירותי הזיהוי חלה. אפשר לעבור על הטקסט ולערוך אותו לפני השמירה.';

  @override
  String get speechDictationDisclosureAccept => 'המשך';

  @override
  String get speechDictationDisclosureDecline => 'לא עכשיו';

  @override
  String get speechDictationLanguagePickerTitle => 'בחירת שפת הכתבה';

  @override
  String get speechDictationListeningLabel => 'מקשיב…';

  @override
  String get speechDictationStopAndApplyAction => 'עצור והחל';

  @override
  String get speechDictationDiscardAction => 'בטל';

  @override
  String get speechDictationUnavailable => 'הכתבה קולית אינה זמינה במכשיר הזה.';

  @override
  String get speechDictationError =>
      'לא ניתן היה להשלים את ההכתבה הקולית. נסה/י שוב.';

  @override
  String get speechDictationTooLong => 'הטקסט שהוכתב ארוך מדי עבור שדה זה.';

  @override
  String get speechDictationPhoneInvalid =>
      'מספר הטלפון שהוכתב אינו תקין עבור המדינה שנבחרה.';

  @override
  String get notificationsPermissionDeniedTitle => 'תזכורות חסומות';

  @override
  String get notificationsPermissionDeniedBody =>
      'כדי לקבל תזכורות, יש לאפשר תזכורות בהגדרות המכשיר';

  @override
  String get notificationsOpenSettings => 'הגדרות';

  @override
  String get notificationsEnable => 'הפעלת התראות';

  @override
  String get notificationsSetTime => 'הגדרת שעה';

  @override
  String get notificationsDebugPanelEnabled => 'לוח ניפוי התזכורות הופעל';

  @override
  String get notificationsDebugPanelHidden => 'לוח ניפוי התזכורות הוסתר';

  @override
  String get resetReminderCancellationFailed =>
      'לא ניתן לבטל את התזכורת. הנתונים שלך לא אופסו.';

  @override
  String get resetDataFailed => 'לא ניתן לאפס את הנתונים שלך. נסה/י שוב.';

  @override
  String get authLoginTab => 'התחברות';

  @override
  String get authSignupTab => 'הרשמה';

  @override
  String get authSkip => 'להמשיך בלי חשבון';

  @override
  String get authEmailHint => 'כתובת אימייל';

  @override
  String get authPasswordHint => 'הסיסמה שלך';

  @override
  String get authConfirmPasswordHint => 'אימות סיסמה';

  @override
  String get authNameHint => 'שם מלא';

  @override
  String get authLoginButton => 'התחברות';

  @override
  String get authSignupButton => 'יצירת חשבון';

  @override
  String get authForgotPassword => 'שכחת סיסמה?';

  @override
  String get authGoogleButton => 'המשך עם Google';

  @override
  String get authAppleButton => 'המשך עם Apple';

  @override
  String get authEmailSignIn => 'התחברות עם אימייל';

  @override
  String get authLandingIntro =>
      'התוכנית האישית שלך לרגעים קשים, תמיד בהישג יד.';

  @override
  String get authGuestNote =>
      'בלי חשבון הכול נשמר על המכשיר בלבד. אפשר לחבר חשבון בהמשך, כדי לגבות ולסנכרן.';

  @override
  String get authEmailFieldLabel => 'האימייל שלך';

  @override
  String get authFieldRequired => 'שדה חובה';

  @override
  String get authErrorInvalidEmail => 'כתובת אימייל לא תקינה';

  @override
  String get authErrorWeakPassword => 'הסיסמה חייבת להכיל לפחות 6 תווים';

  @override
  String get authErrorPasswordMismatch => 'הסיסמאות אינן תואמות';

  @override
  String get authErrorUserNotFound => 'שם משתמש או סיסמה שגויים';

  @override
  String get authErrorEmailInUse => 'כבר קיים חשבון עם כתובת אימייל זו';

  @override
  String get authErrorGeneric => 'אירעה שגיאה. נסו שנית.';

  @override
  String get authErrorGoogleInterrupted => 'ההתחברות הופסקה. אפשר לנסות שוב.';

  @override
  String get authErrorGoogleUiUnavailable =>
      'לא ניתן לפתוח את חלון ההתחברות. יש לחזור למסך זה ולנסות שוב.';

  @override
  String get authErrorGoogleRestart =>
      'לא ניתן להתחיל התחברות עם Google. יש לסגור ולפתוח מחדש את האפליקציה לפני ניסיון נוסף. אם הבעיה נמשכת, יש לפנות לתמיכה.';

  @override
  String get authErrorGoogleCleanupPending =>
      'יציאה מ-Google עדיין מתבצעת. יש לנסות שוב בקרוב. אם ההתחברות עדיין אינה זמינה, יש לסגור ולפתוח מחדש את האפליקציה.';

  @override
  String get authForgotPasswordTitle => 'איפוס סיסמה';

  @override
  String get authForgotPasswordHint => 'הכניסו כתובת אימייל';

  @override
  String get authForgotPasswordButton => 'לקבלת קישור לאיפוס';

  @override
  String get authForgotPasswordSuccess => 'בידקו את תיבת הדואר לקישור איפוס';

  @override
  String get authSignOut => 'התנתקות';

  @override
  String get accountDetails => 'פרטי החשבון';

  @override
  String get deletionReceiptTitle => 'מצב מחיקת החשבון';

  @override
  String get deleteAccount => 'מחיקת החשבון';

  @override
  String get deletionSave => 'כדאי לשמור עותק לפני המחיקה';

  @override
  String get deletionWarning =>
      'מחיקת החשבון מסירה את הפרופיל ואת התזכורות. גם התוכנית האישית, היומן, התמונות ושאר נתוני האפליקציה במכשיר הזה יימחקו, כולל כל מה שנשמר במצב אורח לפני ההתחברות.';

  @override
  String get deletionCopies =>
      'אפשר לחזור עכשיו ולשמור כל מה שחשוב לך. עותקים מחוץ לאפליקציה יישארו במקומם. ייתכן שמכשירים אחרים יצטרכו להתחבר שוב לרשת.';

  @override
  String get deletionTiming =>
      'המחיקה מתחילה מיד כשהשרת מקבל את הבקשה ואי אפשר לבטל אותה. ניסיונות חוזרים עשויים להאריך את התהליך. נשמור תיעוד של הבקשה למשך 30 יום מסיום המחיקה כדי להציג את מצבה ולמנוע כפילויות.';

  @override
  String get deletionVerify => 'אימות זהות';

  @override
  String get deletionVerifyHint =>
      'קודם נאמת שזה החשבון שלך. אישור המחיקה יופיע בשלב הבא.';

  @override
  String get deletionVerifyFailed =>
      'לא הצלחנו לאמת את החשבון. כדאי לבדוק את החיבור לרשת ולנסות שוב עם אותו חשבון.';

  @override
  String get deletionAppleRecovery =>
      'החשבון מקושר ל-Apple. למחיקתו אפשר להשתמש ב-iPhone עם כניסה דרך Apple או לפנות לתמיכה. צוות התמיכה יאמת את הבעלות על החשבון ויבקש אישור למחיקה. אין לשתף סיסמאות או קודים.';

  @override
  String get deletionUnavailable =>
      'אי אפשר לאמת את החשבון כאן. יש להתחבר שוב במכשיר שתומך בשיטת הכניסה שלך.';

  @override
  String get deletionConfirm => 'למחוק את החשבון לצמיתות?';

  @override
  String get deletionConfirmAction => 'מחיקה לצמיתות';

  @override
  String get deletionBack => 'חזרה';

  @override
  String get deletionRejected =>
      'הבקשה לא התקבלה. כדי לנסות שוב יש לאמת את החשבון מחדש.';

  @override
  String get deletionContactSupport => 'פנייה לתמיכה';

  @override
  String get deletionCheckStatus => 'ניסיון חוזר למחיקת החשבון';

  @override
  String get deletionPending => 'הבקשה התקבלה. מחיקת החשבון מתבצעת כעת.';

  @override
  String get deletionComplete => 'החשבון נמחק.';

  @override
  String get deletionUnknown =>
      'ייתכן שמחיקת החשבון כבר החלה. אפשר לנסות שוב או לפנות לתמיכה אם לא ניתן להיכנס.';

  @override
  String get deletionCleanupFailed =>
      'הבקשה התקבלה. יש לנסות שוב כדי להשלים את מחיקת הנתונים מהמכשיר הזה.';

  @override
  String get deletionDone => 'סיום';

  @override
  String get authSignOutConfirmTitle => 'להתנתק?';

  @override
  String get authSignOutConfirmBody =>
      'יהיה עליך להתחבר שוב כדי לגשת לכל התכונות.';

  @override
  String get authNotSignedInTitle => 'יש להתחבר כדי להפעיל תזכורות';

  @override
  String get authNotSignedInBody => 'בכדי להפעיל תזכורות, יש להתחבר לחשבון.';

  @override
  String get authNotSignedInButton => 'התחברות';

  @override
  String get moodMedicineTitle => 'מעקב מצב רוח ורפואה אישית';

  @override
  String get moodMedicineSubtitle =>
      'לזהות דפוסים במצב הרוח ובפעילויות היומיומיות.';

  @override
  String get moodMedicineQuickCheckIn => 'בדיקה מהירה';

  @override
  String get moodMedicineCheckIn => 'בדיקה';

  @override
  String get moodMedicineHowFeel => 'איך מרגישים עכשיו?';

  @override
  String get moodMedicineChooseMood => 'לבחור מצב רוח אחד';

  @override
  String get moodMedicineMoodVeryLow => 'נמוך מאוד';

  @override
  String get moodMedicineMoodLow => 'נמוך';

  @override
  String get moodMedicineMoodOkay => 'בסדר';

  @override
  String get moodMedicineMoodGood => 'טוב';

  @override
  String get moodMedicineMoodVeryGood => 'טוב מאוד';

  @override
  String get moodMedicineEmotions => 'רגשות';

  @override
  String get moodMedicineEmotionsHint => 'אפשר לבחור את כל הרגשות שמתאימים.';

  @override
  String get moodMedicineEmotionCalm => 'רגוע.ה';

  @override
  String get moodMedicineEmotionSad => 'עצב';

  @override
  String get moodMedicineEmotionAnxious => 'חרדה';

  @override
  String get moodMedicineEmotionIrritated => 'עצבנות';

  @override
  String get moodMedicineEmotionTired => 'עייפות';

  @override
  String get moodMedicineEmotionGrateful => 'הכרת תודה';

  @override
  String get moodMedicineEmotionHopeful => 'תקווה';

  @override
  String get moodMedicineEmotionOverwhelmed => 'מוצף.ת';

  @override
  String get moodMedicineEmotionLonely => 'בדידות';

  @override
  String get moodMedicineEmotionEnergized => 'אנרגטי.ת';

  @override
  String get moodMedicineManageEmotions => 'ניהול רגשות';

  @override
  String get moodMedicineEmotionsInList => 'ברשימה שלי';

  @override
  String get moodMedicineMoreEmotions => 'עוד רגשות';

  @override
  String get moodMedicineCustomEmotions => 'הרגשות שלי';

  @override
  String get moodMedicineAdd => 'הוספה';

  @override
  String get moodMedicineAddCustomEmotion => 'הוספת רגש אישי';

  @override
  String get moodMedicineEditCustomEmotion => 'עריכת רגש אישי';

  @override
  String get moodMedicineEmotionName => 'שם הרגש';

  @override
  String get moodMedicineEmotionNameRequired => 'יש להזין שם לרגש.';

  @override
  String get moodMedicineEmotionDuplicate =>
      'הרגש הזה כבר קיים. אם הוא לא מופיע ברשימה, אפשר למצוא אותו תחת \"עוד רגשות\".';

  @override
  String get moodMedicineDeleteEmotionTitle => 'למחוק את הרגש?';

  @override
  String get moodMedicineDeleteEmotionBody =>
      'הוא לא יופיע בבדיקות עתידיות. בדיקות קודמות ישמרו את השם שנשמר.';

  @override
  String get moodMedicineDeleteEmotionConfirm => 'מחיקת רגש';

  @override
  String get moodMedicineEmotionsEmpty =>
      'אין רגשות ברשימה. אפשר להוסיף דרך \"ניהול רגשות\".';

  @override
  String get moodMedicineActivityIcon => 'סמל';

  @override
  String get moodMedicineActivityIconDefault => 'לב (ברירת מחדל)';

  @override
  String get moodMedicineActivityColor => 'צבע';

  @override
  String get moodMedicineColorGrey => 'אפור';

  @override
  String get moodMedicineColorPurple => 'סגול';

  @override
  String get moodMedicineColorBlue => 'כחול';

  @override
  String get moodMedicineColorGreen => 'ירוק';

  @override
  String get moodMedicineColorOrange => 'כתום';

  @override
  String get moodMedicineColorRed => 'אדום';

  @override
  String get moodMedicineEmotionJoyful => 'שמח.ה';

  @override
  String get moodMedicineEmotionContent => 'מסופק.ת';

  @override
  String get moodMedicineEmotionProud => 'גאה';

  @override
  String get moodMedicineEmotionLoved => 'אהוב.ה';

  @override
  String get moodMedicineEmotionConnected => 'מחובר.ת';

  @override
  String get moodMedicineEmotionExcited => 'נרגש.ת';

  @override
  String get moodMedicineEmotionMotivated => 'מלא.ת מוטיבציה';

  @override
  String get moodMedicineEmotionRelieved => 'הקלה';

  @override
  String get moodMedicineEmotionPeaceful => 'שלווה';

  @override
  String get moodMedicineEmotionCurious => 'סקרן.ית';

  @override
  String get moodMedicineEmotionInspired => 'מלא.ת השראה';

  @override
  String get moodMedicineEmotionConfident => 'בטוח.ה בעצמי';

  @override
  String get moodMedicineEmotionAngry => 'כועס.ת';

  @override
  String get moodMedicineEmotionFrustrated => 'מתוסכל.ת';

  @override
  String get moodMedicineEmotionStressed => 'לחוץ.ה';

  @override
  String get moodMedicineEmotionDisappointed => 'מאוכזב.ת';

  @override
  String get moodMedicineEmotionHurt => 'פגוע.ה';

  @override
  String get moodMedicineEmotionInsecure => 'חסר.ת ביטחון';

  @override
  String get moodMedicineEmotionConfused => 'מבולבל.ת';

  @override
  String get moodMedicineEmotionFearful => 'פחד';

  @override
  String get moodMedicineEmotionBored => 'משועמם.ת';

  @override
  String get moodMedicineEmotionEmpty => 'ריקנות';

  @override
  String get moodMedicineEmotionRestless => 'חסר.ת מנוחה';

  @override
  String get moodMedicineEmotionGuilt => 'אשמה';

  @override
  String get moodMedicineOptionalNote => 'הערה אופציונלית';

  @override
  String get moodMedicineNoteHint => 'מה חשוב לזכור?';

  @override
  String get moodMedicineNotePrivacy =>
      'ההערות נשארות במכשיר הזה ולא נכללות בדוחות אלא אם בוחרים לכלול אותן.';

  @override
  String get moodMedicineContinue => 'המשך';

  @override
  String get moodMedicineBack => 'חזרה';

  @override
  String get moodMedicineSave => 'שמירת בדיקה';

  @override
  String get moodMedicineSaving => 'שומר…';

  @override
  String get moodMedicineCancel => 'ביטול';

  @override
  String get moodMedicineClose => 'סגירה';

  @override
  String get moodMedicineCheckInSaved => 'הבדיקה נשמרה.';

  @override
  String get moodMedicineCheckInPrompt => 'בדיקה מהירה להיום';

  @override
  String get moodMedicineCheckInPromptBody =>
      'עדיין לא נשמרה בדיקת מצב רוח להיום. גם דקה אחת מספיקה.';

  @override
  String get moodMedicineActivities => 'פעילויות';

  @override
  String get moodMedicineActivitiesHint => 'אפשר לבחור כל דבר שהיה חלק מהיום.';

  @override
  String get moodMedicineManageActivities => 'ניהול פעילויות';

  @override
  String get moodMedicineDefaultActivities => 'פעילויות מוצעות';

  @override
  String get moodMedicineHiddenActivities => 'פעילויות מוסתרות';

  @override
  String get moodMedicineCustomActivities => 'הפעילויות שלי';

  @override
  String get moodMedicineNoCustomActivities => 'עדיין אין פעילויות אישיות.';

  @override
  String get moodMedicineNoActivitiesSelected => 'לא נבחרו פעילויות';

  @override
  String get moodMedicineHide => 'הסתרה';

  @override
  String get moodMedicineRestore => 'שחזור';

  @override
  String get moodMedicineEdit => 'עריכה';

  @override
  String get moodMedicineDelete => 'מחיקה';

  @override
  String get moodMedicineAddCustomActivity => 'הוספת פעילות אישית';

  @override
  String get moodMedicineEditCustomActivity => 'עריכת פעילות אישית';

  @override
  String get moodMedicineActivityName => 'שם הפעילות';

  @override
  String get moodMedicineActivityNameHint => 'לדוגמה, גינון';

  @override
  String get moodMedicineActivityNameRequired => 'יש להזין שם לפעילות.';

  @override
  String get moodMedicineSaveActivity => 'שמירת פעילות';

  @override
  String get moodMedicineDeleteActivityTitle => 'למחוק את הפעילות?';

  @override
  String get moodMedicineDeleteActivityBody =>
      'היא לא תופיע בבדיקות עתידיות. בדיקות קודמות ישמרו את השם שנשמר.';

  @override
  String get moodMedicineDeleteActivityConfirm => 'מחיקת פעילות';

  @override
  String get moodMedicineActivityHistoryNote =>
      'שינוי או מחיקה של פעילות לא ישנו בדיקות קודמות.';

  @override
  String get moodMedicineActivityPhysicalActivity => 'תנועה';

  @override
  String get moodMedicineActivityPhysicalActivityDescription =>
      'אפשר לרשום הליכה, מתיחות, ספורט, הגעה פעילה ממקום למקום או כל תנועה שנעימה לך.';

  @override
  String get moodMedicineActivityPhysicalActivityGuidance =>
      'הנחיות ארגון הבריאות העולמי למבוגרים כוללות 150–300 דקות של פעילות מתונה או 75–150 דקות של פעילות נמרצת בשבוע. כל כמות של תנועה עדיפה על חוסר תנועה.';

  @override
  String get moodMedicineActivityRestorativeSleep => 'שינה';

  @override
  String get moodMedicineActivityRestorativeSleepDescription =>
      'אפשר לשים לב לשגרת שינה, למנוחה או ללילה של שינה שהרגיש משקם.';

  @override
  String get moodMedicineActivityRestorativeSleepGuidance =>
      'לפי ה-CDC, מבוגרים בגיל 18–60 זקוקים בדרך כלל ל-7 שעות שינה או יותר בכל לילה; הצורך משתנה עם הגיל.';

  @override
  String get moodMedicineActivityNourishingMeal => 'ארוחה מזינה';

  @override
  String get moodMedicineActivityNourishingMealDescription =>
      'אפשר לשים לב לארוחה סדירה, לשתייה או לבחירה תזונתית אחרת שתמכה ביום.';

  @override
  String get moodMedicineActivityNourishingMealGuidance =>
      'NIMH כולל ארוחות בריאות וסדירות ושתייה מספקת בין רעיונות לטיפול עצמי יומיומי.';

  @override
  String get moodMedicineActivitySocialConnection => 'קשר חברתי';

  @override
  String get moodMedicineActivitySocialConnectionDescription =>
      'אפשר לרשום הודעה, שיחה, פעילות משותפת או קשר משמעותי אחר.';

  @override
  String get moodMedicineActivitySocialConnectionGuidance =>
      'ה-CDC מציע מעשים קטנים של חיבור ומציין שאין מינון או הנחיה רשמיים לקשר חברתי.';

  @override
  String get moodMedicineActivityDaylightNature => 'אור יום וטבע';

  @override
  String get moodMedicineActivityDaylightNatureDescription =>
      'אפשר לשים לב לזמן בחוץ, לאור יום או לרגע בטבע שהיה משמעותי.';

  @override
  String get moodMedicineActivityDaylightNatureGuidance =>
      'NIMH מציין זמן בטבע בין פעילויות שיש אנשים שנהנים מהן כחלק מטיפול עצמי.';

  @override
  String get moodMedicineActivityMusic => 'מוזיקה';

  @override
  String get moodMedicineActivityMusicDescription =>
      'אפשר לרשום האזנה, נגינה או יצירת מוזיקה אם היא הייתה חלק מהיום.';

  @override
  String get moodMedicineActivityMusicGuidance =>
      'NIMH מציין האזנה למוזיקה בין פעילויות שיש אנשים שנהנים מהן כחלק מטיפול עצמי.';

  @override
  String get moodMedicineActivityLaughter => 'צחוק';

  @override
  String get moodMedicineActivityLaughterDescription =>
      'אפשר לרשום רגע של צחוק או קלילות שהיה משמעותי.';

  @override
  String get moodMedicineActivityLaughterGuidance =>
      'זוהי תצפית אישית, ולא טיפול או הבטחה לאיך שצריך להרגיש.';

  @override
  String get moodMedicineActivityActsOfKindness => 'מעשי טוב לב';

  @override
  String get moodMedicineActivityActsOfKindnessDescription =>
      'אפשר לרשום מחווה קטנה של אכפתיות, נתינה או עזרה שהייתה משמעותית.';

  @override
  String get moodMedicineActivityActsOfKindnessGuidance =>
      'קשר יכול לכלול מעשים קטנים של נתינה וקבלה; כדאי לבחור במה שמתאים.';

  @override
  String get moodMedicineSource => 'מקור';

  @override
  String get moodMedicineOpenSource => 'פתיחת מקור';

  @override
  String get moodMedicineSourceWhoPhysicalActivity => 'WHO: פעילות גופנית';

  @override
  String get moodMedicineSourceCdcSleep => 'CDC: על שינה';

  @override
  String get moodMedicineSourceNimhSelfCare => 'NIMH: טיפול בבריאות הנפש';

  @override
  String get moodMedicineSourceCdcConnection => 'CDC: שיפור הקשר החברתי';

  @override
  String get moodMedicineEducation => 'רפואה אישית';

  @override
  String get moodMedicineEducationDoseTitle => 'D.O.S.E. בהקשר';

  @override
  String get moodMedicineEducationDoseIntro =>
      'D.O.S.E. הוא קיצור נפוץ בהקשר של רווחה לדופמין, אוקסיטוצין, סרוטונין ואנדורפינים. הוא יכול להזמין תשומת לב למה שתומך בך, ולא לקבוע מה הגוף אמור לעשות.';

  @override
  String get moodMedicineEducationDisclaimer =>
      'המידע כאן אינו ייעוץ, אבחון או טיפול רפואי. פעילויות אינן משחררות בהכרח או בוודאות חומר כימי מסוים במוח. במקרה של דאגה בריאותית, כדאי לפנות לאיש.ת מקצוע מוסמך.ת.';

  @override
  String get moodMedicineDoseDopamine => 'דופמין';

  @override
  String get moodMedicineDoseDopamineDescription =>
      'מוליך עצבי המעורב בכמה תפקודי מוח, בהם תגמול, תנועה ומוטיבציה.';

  @override
  String get moodMedicineDoseOxytocin => 'אוקסיטוצין';

  @override
  String get moodMedicineDoseOxytocinDescription =>
      'הורמון ומוליך עצבי המעורב בקשר חברתי ובתפקודי גוף נוספים.';

  @override
  String get moodMedicineDoseSerotonin => 'סרוטונין';

  @override
  String get moodMedicineDoseSerotoninDescription =>
      'מוליך עצבי המעורב בתפקודי גוף רבים, בהם מצב רוח, שינה ועיכול.';

  @override
  String get moodMedicineDoseEndorphins => 'אנדורפינים';

  @override
  String get moodMedicineDoseEndorphinsDescription =>
      'פפטידים אופיואידיים טבעיים המעורבים בתגובות לכאב וללחץ.';

  @override
  String get moodMedicineVideoTitle => 'סרטון על רפואה אישית';

  @override
  String get moodMedicineVideoPlaceholder =>
      'כאן יופיע בקרוב סרטון חינוכי קצר.';

  @override
  String get moodMedicineInsights => 'תובנות';

  @override
  String get moodMedicineViewInsights => 'הצגת תובנות';

  @override
  String get moodMedicineToday => 'היום';

  @override
  String get moodMedicineWeek => 'שבוע';

  @override
  String get moodMedicineMonth => 'חודש';

  @override
  String get moodMedicineYear => 'שנה';

  @override
  String get moodMedicineTrend => 'מגמת מצב רוח';

  @override
  String moodMedicineTrendSummary(String range, String summary) {
    return 'מגמת מצב הרוח עבור $range: $summary';
  }

  @override
  String get moodMedicineActivitiesOverlay => 'פעילויות בבדיקות האלה';

  @override
  String get moodMedicineEachCheckIn => 'מצב הרוח בכל בדיקה';

  @override
  String get moodMedicineNoEntries => 'עדיין אין בדיקות בטווח הזה.';

  @override
  String moodMedicineTrendOmitted(int limit, int omitted) {
    String _temp0 = intl.Intl.pluralLogic(
      omitted,
      locale: localeName,
      other: '$omitted בדיקות ישנות יותר אינן מוצגות.',
      one: 'בדיקה ישנה יותר אחת אינה מוצגת.',
    );
    return 'מוצגות $limit הבדיקות האחרונות; $_temp0';
  }

  @override
  String get moodMedicineOneEntry =>
      'נשמרה בדיקה אחת. בדיקות נוספות יעזרו להבהיר את המגמה.';

  @override
  String get moodMedicineAssociation => 'קשר עם פעילות';

  @override
  String get moodMedicineAssociationExplanation =>
      'ההשוואה היא בין ממוצעי מצב הרוח היומיים בימים עם פעילות ובימים בלעדיה. היא מציגה קשר, לא סיבה.';

  @override
  String get moodMedicineAssociationUnavailable =>
      'כדי להציג קשר נדרשים לפחות שלושה ימי דיווח עם הפעילות ושלושה ימים בלעדיה.';

  @override
  String moodMedicineAssociationSummary(
    String activity,
    String withMood,
    String withoutMood,
  ) {
    return 'בימים שבהם נרשמה $activity, הממוצע היומי היה $withMood; בימי דיווח אחרים הוא היה $withoutMood.';
  }

  @override
  String get moodMedicineWithActivity => 'ימים עם פעילות';

  @override
  String get moodMedicineWithoutActivity => 'ימים ללא פעילות';

  @override
  String get moodMedicineAssociationNotCausation => 'קשר אינו מעיד על סיבתיות.';

  @override
  String get moodMedicineExport => 'ייצוא דוח';

  @override
  String get moodMedicineExportReportTitle => 'דוח מעקב מצב רוח';

  @override
  String get moodMedicineExportRange => 'טווח תאריכים';

  @override
  String get moodMedicineExportPdf => 'PDF';

  @override
  String get moodMedicineExportPng => 'תמונה (PNG)';

  @override
  String get moodMedicineShare => 'שיתוף';

  @override
  String get moodMedicineDownload => 'הורדה';

  @override
  String get moodMedicinePreparingExport => 'מכינים דוח…';

  @override
  String get moodMedicineIncludeNotes => 'לכלול הערות אישיות';

  @override
  String get moodMedicineNotesPrivacy =>
      'כבוי כברירת מחדל. הערות עשויות לכלול מידע רגיש ונכללות רק לאחר הפעלה מפורשת.';

  @override
  String get moodMedicineNotesExcluded => 'הערות אישיות אינן נכללות.';

  @override
  String get moodMedicineExportSources => 'מקורות חינוכיים';

  @override
  String get moodMedicineExportError =>
      'לא ניתן היה להכין את הדוח. אפשר לנסות שוב.';

  @override
  String get moodMedicineRetry => 'ניסיון חוזר';

  @override
  String get moodMedicineSaveFailed => 'הבדיקה לא נשמרה. הטיוטה עדיין כאן.';

  @override
  String get moodMedicineLoading => 'טוענים את מעקב מצב הרוח…';

  @override
  String get moodMedicineNotMedicalAdvice =>
      'הכלי מיועד להתבוננות אישית ואינו ייעוץ, אבחון או טיפול רפואי.';

  @override
  String get moodMedicineReportNoNotes => 'לא נכללו הערות אישיות';

  @override
  String get moodMedicineView => 'צפייה';

  @override
  String get moodMedicinePreviewPdf => 'תצוגה מקדימה של PDF';

  @override
  String get moodMedicinePreviewPng => 'תצוגה מקדימה של תמונה';

  @override
  String get moodMedicinePreviewError =>
      'לא ניתן היה לפתוח את התצוגה המקדימה של הדוח. אפשר לנסות שוב.';

  @override
  String get moodMedicinePngPrintGuidance =>
      'להדפסה אמינה של דוחות ארוכים, כדאי לבחור ב-PDF.';

  @override
  String get moodMedicinePngTooLarge =>
      'דוח ה-PNG הזה גדול מדי. כדאי לבחור ב-PDF לקבלת דוח אמין.';

  @override
  String get moodMedicineRecoveryTitle => 'היסטוריית מצב הרוח דורשת תשומת לב';

  @override
  String get moodMedicineRecoveryBody =>
      'לא ניתן היה לקרוא את היסטוריית הרפואה האישית שנשמרה. אפשר לנסות שוב כדי לשמור עליה, או למחוק רק את ההיסטוריה שאינה קריאה ולהתחיל היסטוריה ריקה.';

  @override
  String get moodMedicineDiscardUnreadable => 'מחיקת היסטוריה שאינה קריאה';

  @override
  String get moodMedicineDiscardUnreadableTitle =>
      'למחוק את היסטוריית מצב הרוח שאינה קריאה?';

  @override
  String get moodMedicineDiscardUnreadableBody =>
      'פעולה זו מחליפה רק את היסטוריית הרפואה האישית במכשיר זה בהיסטוריה ריקה. לא ניתן לבטל פעולה זו.';

  @override
  String get breathingTitle => 'לזכור לנשום';

  @override
  String get breathingIntro =>
      'עצרו לרגע. שמונה מעגלי נשימה בקצב נעים, בזמן שמתאים לכם.';

  @override
  String get breathingGuidance =>
      'בפעמים הראשונות, מומלץ מאוד לתרגל בשכיבה או בישיבה נינוחה. הניחו בעדינות יד אחת על הבטן ויד שנייה על החזה, והרגישו כיצד היד שעל הבטן עולה בשאיפה ושוקעת בנשיפה.';

  @override
  String get breathingCredits =>
      'התרגול \'לזכור לנשום\' פותח בהשראת אפליקציית Breathe2Relax מבית ה-T2 / משרד הביטחון האמריקאי (US Department of Defense). הפיצ\'ר נשען על פרוטוקולים מחקריים לוויסות המערכת הפיזיולוגית, בשילוב תובנות וליווי של מומחים מניסיון אישי בשטח בתחום בריאות הנפש והשיקום, לחיזוק החוסן הנפשי באפליקציית Living Positively.';

  @override
  String get breathingInfo => 'על התרגול';

  @override
  String get breathingExplanation =>
      'בנשימה שטוחה החלק העליון של החזה נע לעיתים יותר. בנשימה סרעפתית מכניסים אוויר בעדינות דרך האף ונותנים לבטן להתרחב בשאיפה ולשקוע בנשיפה. בחרו קצב נוח. אפשר להשהות או לעצור בכל זמן שתרצו.';

  @override
  String get breathingQuickStart => 'התחל תרגול מהיר';

  @override
  String get breathingCustomize => 'התאמה אישית';

  @override
  String get breathingHistory => 'יומן תרגולים';

  @override
  String get breathingBasic => 'תרגול בסיסי';

  @override
  String get breathingBox => 'נשימה מרובעת';

  @override
  String get breathingCustom => 'תרגול מותאם אישית';

  @override
  String get breathingStart => 'התחלת התרגול הנבחר';

  @override
  String get breathingSkip => 'דלג';

  @override
  String get breathingNext => 'הבא';

  @override
  String get breathingSave => 'שמירת ההגדרות';

  @override
  String get breathingBack => 'חזרה';

  @override
  String breathingStep(int step) {
    return 'שלב $step מתוך 3';
  }

  @override
  String get breathingBackground => 'בחירת רקע';

  @override
  String get breathingForest => 'יער';

  @override
  String get breathingMountains => 'הרים';

  @override
  String get breathingCosmos => 'קוסמוס';

  @override
  String get breathingBeach => 'חוף ים';

  @override
  String get breathingFlowers => 'פרחים';

  @override
  String get breathingSunset => 'שקיעה';

  @override
  String get breathingHouse => 'בית מינימליסטי';

  @override
  String get breathingMonastery => 'מנזר';

  @override
  String get breathingPersonal => 'התמונה שלי';

  @override
  String get breathingChoosePhoto => 'בחירת תמונה אישית';

  @override
  String get breathingPhotoLocal =>
      'עותק מוקטן של תמונה אחת נשמר במכשיר בלבד, ללא העלאה לשרת.';

  @override
  String get breathingInhaleDuration => 'משך שאיפה';

  @override
  String get breathingExhaleDuration => 'משך נשיפה';

  @override
  String get breathingInhale => 'להכניס אוויר';

  @override
  String get breathingExhale => 'להוציא אוויר';

  @override
  String get breathingHold => 'להשהות';

  @override
  String get breathingMeasure => 'לחצו והחזיקו למדידה';

  @override
  String get breathingMeasureHint =>
      'שחררו עם סיום הנשימה. בחרו בין 3 ל־9 שניות, או השתמשו בכפתורי המינוס והפלוס.';

  @override
  String breathingSeconds(num seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString שניות';
  }

  @override
  String get breathingDecrease => 'קיצור משך הנשימה בשנייה';

  @override
  String get breathingIncrease => 'הארכת משך הנשימה בשנייה';

  @override
  String get breathingPreMessage =>
      'בואו נבדוק מה שלומכם ברגע זה. התרגול הוא הזמנה להירגע ולהאט את הקצב.';

  @override
  String get breathingStressQuestion => 'מה רמת הלחץ כרגע? (1–10)';

  @override
  String get breathingNoRating => 'לא נרשם';

  @override
  String get breathingBefore => 'לפני';

  @override
  String get breathingAfter => 'אחרי';

  @override
  String get breathingCompleteMessage =>
      'כל הכבוד. הענקתם לגוף ולנפש רגע של שקט, הרגעה והאטת הקצב. כל תרגול כזה מחזק אתכם.';

  @override
  String get breathingStoppedMessage =>
      'כל נשימה מודעת שלקחתם היא רווח נקי עבורכם. מצוין שהקשבתם לגוף ועצרתם כשזה הרגיש נכון. אפשר לחזור ולתרגל שוב בכל זמן שתרצו.';

  @override
  String get breathingPause => 'השהיה';

  @override
  String get breathingPaused => 'התרגול מושהה';

  @override
  String get breathingContinue => 'המשך';

  @override
  String get breathingRestart => 'התחל מחדש';

  @override
  String get breathingEnd => 'סיום תרגול';

  @override
  String get breathingDone => 'סיום';

  @override
  String get breathingShowCircle => 'הצגת מעגל הנשימה';

  @override
  String get breathingHideCircle => 'הסתרת מעגל הנשימה';

  @override
  String get breathingShowText => 'הצגת הנחיות הטקסט';

  @override
  String get breathingHideText => 'הסתרת הנחיות הטקסט';

  @override
  String get breathingShowControls => 'הצגת כפתורי השליטה';

  @override
  String get breathingHideControls => 'הסתרת כפתורי השליטה';

  @override
  String breathingCycle(int cycle) {
    return 'מעגל $cycle מתוך 8';
  }

  @override
  String breathingCompletedCycles(int cycles) {
    return 'מעגלים שהושלמו: $cycles מתוך 8';
  }

  @override
  String get breathingLoading => 'טוען את התרגול…';

  @override
  String get breathingRetry => 'ניסיון נוסף';

  @override
  String get breathingSaveFailed =>
      'השינויים טרם נשמרו. אפשר לנסות שוב לפני היציאה.';

  @override
  String get breathingError => 'לא ניתן להשלים את הפעולה. הבחירה הקודמת נשמרה.';

  @override
  String get breathingRecoveryTitle => 'נדרשת בדיקה של יומן התרגולים';

  @override
  String get breathingRecoveryBody =>
      'לא ניתן לקרוא את נתוני התרגול השמורים. נסו שוב כדי לשמור עליהם, או בחרו למחוק רק את נתוני הנשימה שאינם ניתנים לקריאה.';

  @override
  String get breathingDiscard => 'מחיקת נתוני נשימה שאינם ניתנים לקריאה';

  @override
  String get breathingDiscardConfirm =>
      'פעולה זו מוחקת מהמכשיר הגדרות נשימה, תמונה ויומן שאינם ניתנים לקריאה. לא ניתן לבטל אותה.';

  @override
  String get breathingCancel => 'ביטול';

  @override
  String get breathingLeaveWithoutSaving => 'יציאה ללא שמירה';

  @override
  String get breathingHistoryEmpty => 'התרגולים שלכם יופיעו כאן.';

  @override
  String get breathingCompleted => 'הושלם';

  @override
  String get breathingStopped => 'הסתיים מוקדם';

  @override
  String get reminderTitleFirst => 'הזכר';

  @override
  String get reminderTitleSecond => 'לי';

  @override
  String get reminderPageSubtitle => 'בחרו תזכורות שיתאימו ליום שלכם';

  @override
  String get reminderAppSection => 'תזכורת מהאפליקציה';

  @override
  String get reminderAppTitle => 'מסר חיזוק יומי';

  @override
  String get reminderAppSubtitle =>
      'ניצוץ יומי עדין של תקווה ונחמה, להאיר לך את הדרך';

  @override
  String get reminderQuickSection => 'תזכורות מהירות';

  @override
  String get reminderCustomSection => 'בחירה או יצירה של תזכורת אישית';

  @override
  String get reminderActiveSection => 'תזכורות פעילות';

  @override
  String get reminderEmojiLabel => 'אימוג\'י';

  @override
  String get reminderLabelLabel => 'שם התזכורת';

  @override
  String get reminderAdd => 'הוספת תזכורת';

  @override
  String get reminderLimitReached =>
      'אפשר להפעיל עד 32 תזכורות. יש לכבות אחת לפני הוספת תזכורת נוספת.';

  @override
  String get reminderRemove => 'מחיקת תזכורת';

  @override
  String get reminderQuickExercise => 'פעילות גופנית';

  @override
  String get reminderQuickPills => 'לקחת תרופות';

  @override
  String get reminderQuickMeditate => 'מדיטציה';

  @override
  String get reminderQuickWater => 'לשתות מים';

  @override
  String get reminderQuickRead => 'לקרוא';

  @override
  String get reminderQuickSleep => 'לישון';

  @override
  String get reminderQuickJournal => 'לכתוב ביומן';

  @override
  String get reminderQuickStretch => 'מתיחות';

  @override
  String get reminderQuickBreathe => 'נשימות';

  @override
  String get reminderQuickMusic => 'לנגן';

  @override
  String get reminderQuickFriend => 'לדבר או לבלות עם חבר.ה';
}
