// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get language => 'العربية';

  @override
  String get textDirection => 'rtl';

  @override
  String pageHomeWelcomeGender(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أهلاً وسهلاً!',
        'female': 'أهلاً وسهلاً!',
        'other': 'أهلاً وسهلاً!',
      },
    );
    return '$_temp0';
  }

  @override
  String greetings(Object username) {
    return 'مرحبًا، $username';
  }

  @override
  String otherSuggestions(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اقتراحات أخرى',
        'female': 'اقتراحات أخرى',
        'other': 'اقتراحات أخرى',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionRestartGreeting(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'مرحبًا بك في Living Positively',
        'female': 'مرحبًا بكِ في Living Positively',
        'other': 'مرحبًا في Living Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormPageTemplateAdd(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إضافة',
        'female': 'إضافة',
        'other': 'إضافة',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormPageTemplateAddOwn(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أضف بنفسك',
        'female': 'أضيفي بنفسك',
        'other': 'أضف/ي بنفسك',
      },
    );
    return '$_temp0';
  }

  @override
  String addThanksFormThank(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا',
        'female': 'شكرًا',
        'other': 'شكرًا',
      },
    );
    return '$_temp0';
  }

  @override
  String addFormEdit(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تعديل',
        'female': 'تعديل',
        'other': 'تعديل',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تسجيل الدخول إلى Living Positively',
        'female': 'تسجيل الدخول إلى Living Positively',
        'other': 'تسجيل الدخول إلى Living Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تسجيل الدخول',
        'female': 'تسجيل الدخول',
        'other': 'تسجيل الدخول',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginGoogleButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تسجيل الدخول باستخدام جوجل',
        'female': 'تسجيل الدخول باستخدام جوجل',
        'other': 'تسجيل الدخول باستخدام جوجل',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginNoAccount(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ليس لديك حساب حتى الآن؟',
        'female': 'ليس لديكِ حساب حتى الآن؟',
        'other': 'ليس لديك حساب حتى الآن؟',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginToSignup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إنشاء حساب',
        'female': 'إنشاء حساب',
        'other': 'إنشاء حساب',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginLoginSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تخطي إنشاء الحساب',
        'female': 'تخطي إنشاء الحساب',
        'other': 'تخطي إنشاء الحساب',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إنشاء حساب في Living Positively',
        'female': 'إنشاء حساب في Living Positively',
        'other': 'إنشاء حساب في Living Positively',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إنشاء حساب',
        'female': 'إنشاء حساب',
        'other': 'إنشاء حساب',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpExists(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'هل لديك حساب بالفعل؟',
        'female': 'هل لديكِ حساب بالفعل؟',
        'other': 'هل لديك حساب بالفعل؟',
      },
    );
    return '$_temp0';
  }

  @override
  String signupLoginSignUpToLogin(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تسجيل الدخول',
        'female': 'تسجيل الدخول',
        'other': 'تسجيل الدخول',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageMyPlan(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'خطتي',
        'female': 'خطتي',
        'other': 'خطتي',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageAllPlan(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لرؤية خطتي',
        'female': 'لرؤية خطتي',
        'other': 'لرؤية خطتي',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'خطتي الشخصية',
        'female': 'خطتي الشخصية',
        'other': 'خطتي الشخصية',
      },
    );
    return '$_temp0';
  }

  @override
  String get personalPlanPdfTitle => 'خطتي الشخصية';

  @override
  String personalPlanPdfTitleWithName(String username) {
    return 'الخطة الشخصية لـ$username';
  }

  @override
  String personalPlanPageStartedDownload(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'بدأ التنزيل',
        'female': 'بدأ التنزيل',
        'other': 'بدأ التنزيل',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageFinishDownload(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تم حفظ خطتك في \"التنزيلات\"',
        'female': 'تم حفظ خطتكِ في \"التنزيلات\"',
        'other': 'تم حفظ خطتك في \"التنزيلات\"',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageFinish(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إنهاء',
        'female': 'إنهاء',
        'other': 'إنهاء',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageHasFilled(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لتحديث الخطة',
        'female': 'لتحديث الخطة',
        'other': 'لتحديث الخطة',
      },
    );
    return '$_temp0';
  }

  @override
  String personalPlanPageDidNotFill(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لملء الخطة',
        'female': 'لملء الخطة',
        'other': 'لملء الخطة',
      },
    );
    return '$_temp0';
  }

  @override
  String get personalPlanInfoTooltip => 'معلومات عن هذه الخطة الشخصية';

  @override
  String get personalPlanInfoTitle => 'خطتي الشخصية';

  @override
  String get personalPlanInfoVideo => 'الفيديو';

  @override
  String get personalPlanInfoReadText => 'قراءة النص';

  @override
  String get personalPlanInfoClose => 'إغلاق';

  @override
  String get personalPlanInfoIntro =>
      'خطة عمل وشبكة أمان مخصّصتان لك للتعرّف المبكر إلى لحظات الأزمات والوقاية منها، وتستندان إلى نقاط قوتك الطبيعية ونقاط قوة محيطك.';

  @override
  String get personalPlanInfoExplanation =>
      'تجمع الخطة بين رؤى خبراء ذوي خبرة معيشة وأدوات ثبتت فعاليتها في البحوث والميدان (SPI وRPP). وتهدف إلى المساعدة في تنمية الوعي بعلامات التحذير الشخصية التي تشير إلى بداية أزمة أو تفاقمها، بما يتيح اتخاذ إجراء قبل نشوء خطر. ومن خلال الخطة يمكن:';

  @override
  String get personalPlanInfoBulletTriggers =>
      'التعرّف مسبقًا إلى المحفّزات وعلامات التحذير.';

  @override
  String get personalPlanInfoBulletSelfSoothing =>
      'اختيار أدوات بسيطة للتهدئة الذاتية.';

  @override
  String get personalPlanInfoBulletSupportCircle =>
      'إنشاء دائرة دعم من أشخاص مقرّبين.';

  @override
  String get personalPlanInfoRecommendation =>
      'توصيتنا: من الأفضل ملء الخطة الآن، في حالة من الهدوء، ومشاركتها بسهولة مع شخص عزيز، كي تشعروا دائمًا بأنكم محاطون بالدعم ومستعدون. يمكن ملء الخطة بصورة مستقلة أو بالتعاون مع شخص آخر، ويُوصى بتحديثها من حين إلى آخر، وبالطبع مشاركتها مع من ترونه مناسبًا.';

  @override
  String get personalPlanInfoFurtherReading =>
      '📖 للقراءة ولمزيد من التعمّق في النماذج التي تستند إليها الخطة:';

  @override
  String get personalPlanInfoSpi => 'نموذج SPI (تدخّل خطة السلامة)';

  @override
  String get personalPlanInfoRpp => 'نموذج RPP (خطة الوقاية من الانتكاس)';

  @override
  String homePagePersonalPlanMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'خطتي',
        'female': 'خطتي',
        'other': 'خطتي',
      },
    );
    return '$_temp0';
  }

  @override
  String homePagePersonalPlanSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الأشياء التي ستجعلني أشعر بالتحسن الآن',
        'female': 'الأشياء التي ستجعلني أشعر بالتحسن الآن',
        'other': 'الأشياء التي ستجعلني أشعر بالتحسن الآن',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageTraitsMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'قائمة الصفات',
        'female': 'قائمة الصفات',
        'other': 'قائمة الصفات',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageTraitsSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما أجيده، يُنصح بقراءته مرة واحدة في اليوم',
        'female': 'ما أجيده، يُنصح بقراءته مرة واحدة في اليوم',
        'other': 'ما أجيده، يُنصح بقراءته مرة واحدة في اليوم',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThanksMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'مجلة الامتنان',
        'female': 'مجلة الامتنان',
        'other': 'مجلة الامتنان',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThanksSecondaryTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما أنا ممتنّ له',
        'female': 'ما أنا ممتنّة له',
        'other': 'ما أنا ممتنّ له',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageThankyouPopup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'هذه هي الطريقة لتعزيز مشاعر السعادة لديك.\nالتوصية أن تكون شاكرًا لخمسة أشياء على الأقل كل يوم.\nاستمر في العمل الجيد، وسنلتقي مرة أخرى غدًا.',
        'female': 'هذه هي الطريقة لتعزيز مشاعر السعادة لديكِ.\nالتوصية أن تكوني شاكرةً لخمسة أشياء على الأقل كل يوم.\nاستمري في العمل الجيد، وسنلتقي مرة أخرى غدًا.',
        'other': 'هذه هي الطريقة لتعزيز مشاعر السعادة لديك.\nالتوصية أن تكون شاكرًا لخمسة أشياء على الأقل كل يوم.\nاستمر في العمل الجيد، وسنلتقي مرة أخرى غدًا.',
      },
    );
    return '$_temp0';
  }

  @override
  String homePagePositiveTraitPopup(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تصفّح قائمة صفاتك الإيجابية كل يوم.\nلا تتردد في إضافة المزيد — أضف بكل ثقة.',
        'female': 'تصفّحي قائمة صفاتكِ الإيجابية كل يوم.\nلا تترددي في إضافة المزيد — أضيفي بكل ثقة.',
        'other': 'تصفّح قائمة صفاتك الإيجابية كل يوم.\nلا تتردد في إضافة المزيد — أضف بكل ثقة.',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageGreetings(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'سعداء بعودتك 😊',
        'female': 'سعداء بعودتكِ 😊',
        'other': 'سعداء بعودتك 😊',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageAbout(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'عن التطبيق',
        'female': 'عن التطبيق',
        'other': 'عن التطبيق',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageWellnessTools(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أدوات العافية',
        'female': 'أدوات العافية',
        'other': 'أدوات العافية',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageFeelGood(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أشعر أنني بحالة جيدة',
        'female': 'أشعر أنني بحالة جيدة',
        'other': 'أشعر أنني بحالة جيدة',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageSync(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'مزامنة الحسابات',
        'female': 'مزامنة الحسابات',
        'other': 'مزامنة الحسابات',
      },
    );
    return '$_temp0';
  }

  @override
  String homePageBack(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إغلاق',
        'female': 'إغلاق',
        'other': 'إغلاق',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'رائع!',
        'female': 'رائع!',
        'other': 'رائع!',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لقد أنشأت دليلاً يساعدك خلال اللحظات الصعبة!\nلنستكشف المزيد من أدوات الدعم الذاتي والمرونة النفسية',
        'female': 'لقد أنشأتِ دليلاً يساعدكِ خلال اللحظات الصعبة!\nلنستكشف المزيد من أدوات الدعم الذاتي والمرونة النفسية',
        'other': 'لقد أنشأت دليلاً يساعدك خلال اللحظات الصعبة!\nلنستكشف المزيد من أدوات الدعم الذاتي والمرونة النفسية',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'يمكنك الآن مشاركة خطتك مع الأشخاص المقربين منك، أو تنزيلها على هاتفك',
        'female': 'يمكنكِ الآن مشاركة خطتكِ مع الأشخاص المقربين منكِ، أو تنزيلها على هاتفكِ',
        'other': 'يمكنك الآن مشاركة خطتك مع الأشخاص المقربين منك، أو تنزيلها على هاتفك',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageFinishButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'انتهيت!',
        'female': 'انتهيت!',
        'other': 'انتهيت!',
      },
    );
    return '$_temp0';
  }

  @override
  String get sharePageAddCustomCategory => '+ إضافة فئة مخصصة';

  @override
  String get sharePageCustomCategoryTitle => 'عنوان الفئة';

  @override
  String get sharePageCustomCategoryDescription => 'الوصف';

  @override
  String get sharePageSaveCustomCategory => 'إضافة فئة';

  @override
  String get customCategoryDeleteConfirmation => 'حذف هذه الفئة المخصصة؟';

  @override
  String get builtInCategoryDeleteConfirmation => 'مسح هذا القسم من الخطة؟';

  @override
  String get customCategoryOptionEmpoweringQuotes =>
      'اقتباسات مقوية من المهم أن أتذكرها';

  @override
  String get customCategoryOptionPastEvents => 'أحداث من الماضي للتذكير';

  @override
  String get customCategoryOptionAboutMe => 'أشياء عني من المهم أن نتذكرها';

  @override
  String get customCategoryOptionCustomInput => 'إمكانية كتابة شيء أصلي خاص بي';

  @override
  String sharePageShareTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'كيف تريد مشاركة خطتك؟',
        'female': 'كيف تريدين مشاركة خطتكِ؟',
        'other': 'كيف تريد مشاركة خطتك؟',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageEmergencySendButtonText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'طارئ',
        'female': 'طارئ',
        'other': 'طارئ',
      },
    );
    return '$_temp0';
  }

  @override
  String sharePageRoutineSendButtonText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'روتين',
        'female': 'روتين',
        'other': 'روتين',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تحديث الإعدادات',
        'female': 'تحديث الإعدادات',
        'other': 'تحديث الإعدادات',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إعدادات الحساب',
        'female': 'إعدادات الحساب',
        'other': 'إعدادات الحساب',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsReset(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إعادة ضبط البيانات',
        'female': 'إعادة ضبط البيانات',
        'other': 'إعادة ضبط البيانات',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'كيف تحب أن نناديك؟ (يمكنك استخدام لقب)',
        'female': 'كيف تحبين أن نناديكِ؟ (يمكنكِ استخدام لقب)',
        'other': 'كيف تحب أن نناديك؟ (يمكنك استخدام لقب)',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsGender(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'كيف تفضل أن نخاطبك؟',
        'female': 'كيف تفضلين أن نخاطبك؟',
        'other': 'ما الصيغة المفضلة للمخاطبة؟',
      },
    );
    return '$_temp0';
  }

  @override
  String userSettingsAge(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما هو عمرك؟',
        'female': 'ما هو عمركِ؟',
        'other': 'ما هو عمرك؟',
      },
    );
    return '$_temp0';
  }

  @override
  String settings(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إعدادات',
        'female': 'إعدادات',
        'other': 'إعدادات',
      },
    );
    return '$_temp0';
  }

  @override
  String get darkModeSettingsTitle => 'الوضع الداكن';

  @override
  String get darkModeAlwaysLight => 'وضع فاتح دائمًا';

  @override
  String get darkModeAlwaysDark => 'وضع داكن دائمًا';

  @override
  String get darkModeSleepPromoting => 'مجدول';

  @override
  String get darkModeStartTime => 'وقت البدء';

  @override
  String get darkModeEndTime => 'وقت الانتهاء';

  @override
  String get onboardingAppearanceTitle => 'اختر مظهر التطبيق';

  @override
  String get onboardingAppearanceSubtitle =>
      'اختر العرض الأكثر راحة لك. يمكنك تغيير ذلك لاحقًا من الإعدادات.';

  @override
  String introductionFormFirstPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما الذي يبقيني آمنًا؟',
        'female': 'ما الذي يبقيني آمنة؟',
        'other': 'ما الذي يبقيني آمنًا؟',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSubTitle1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'Living Positively - من أجل السعادة وتعزيز المرونة وتحسين نوعية الحياة',
        'female': 'Living Positively - من أجل السعادة وتعزيز المرونة وتحسين نوعية الحياة',
        'other': 'Living Positively - من أجل السعادة وتعزيز المرونة وتحسين نوعية الحياة',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSubTitle2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أدوات ممتازة للدعم الذاتي وتطوير المرونة النفسية.',
        'female': 'أدوات ممتازة للدعم الذاتي وتطوير المرونة النفسية.',
        'other': 'أدوات ممتازة للدعم الذاتي وتطوير المرونة النفسية.',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormFirstPageSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تخطي',
        'female': 'تخطي',
        'other': 'تخطي',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSkip(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تخطي الاستبيان',
        'female': 'تخطي الاستبيان',
        'other': 'تخطي الاستبيان',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageFillLater(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'املأ لاحقًا',
        'female': 'املئي لاحقًا',
        'other': 'املأ/ي لاحقًا',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'خطتي الشخصية',
        'female': 'خطتي الشخصية',
        'other': 'خطتي الشخصية',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSubTitle1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنت مدعوّ لإنشاء خطة شخصية تقدم الدعم خلال اللحظات الصعبة، لك ولمن حولك.',
        'female': 'أنتِ مدعوّة لإنشاء خطة شخصية تقدم الدعم خلال اللحظات الصعبة، لكِ ولمن حولكِ.',
        'other': 'أنت مدعوّ لإنشاء خطة شخصية تقدم الدعم خلال اللحظات الصعبة، لك ولمن حولك.',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageSubTitle2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'يُنصح بقضاء بضع دقائق الآن للتعامل بشكل أفضل مع التحديات المستقبلية.',
        'female': 'يُنصح بقضاء بضع دقائق الآن للتعامل بشكل أفضل مع التحديات المستقبلية.',
        'other': 'يُنصح بقضاء بضع دقائق الآن للتعامل بشكل أفضل مع التحديات المستقبلية.',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormSecondPageMainTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'هيا نتعرف عليك!',
        'female': 'هيا نتعرف عليكِ!',
        'other': 'هيا نتعرف عليك!',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormSecondPageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أهلاً! سعداء بوجودك هنا!\nنودّ أن نتعرف عليك بشكل أفضل حتى نتمكن من دعمك.',
        'female': 'أهلاً! سعداء بوجودكِ هنا!\nنودّ أن نتعرف عليكِ بشكل أفضل حتى نتمكن من دعمكِ.',
        'other': 'أهلاً! سعداء بوجودك هنا!\nنودّ أن نتعرف عليك بشكل أفضل حتى نتمكن من دعمك.',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تذكيرات بالمحفزات الشائعة وعوامل التصعيد',
        'female': 'تذكيرات بالمحفزات الشائعة وعوامل التصعيد',
        'other': 'تذكيرات بالمحفزات الشائعة وعوامل التصعيد',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'العوامل والأحداث التي شكّلت تحديًا بالنسبة لي في الماضي',
        'female': 'العوامل والأحداث التي شكّلت تحديًا بالنسبة لي في الماضي',
        'other': 'العوامل والأحداث التي شكّلت تحديًا بالنسبة لي في الماضي',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تحتاج إلى مساعدة؟ إليك بعض الاقتراحات',
        'female': 'تحتاجين إلى مساعدة؟ إليكِ بعض الاقتراحات',
        'other': 'بحاجة إلى مساعدة؟ هذه بعض الاقتراحات',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'انقر لإضافة الخيارات التي تناسب خطتك الشخصية',
        'female': 'انقري لإضافة الخيارات التي تناسب خطتكِ الشخصية',
        'other': 'انقر لإضافة الخيارات التي تناسب خطتك الشخصية',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الأعراض وعلامات التحذير',
        'female': 'الأعراض وعلامات التحذير',
        'other': 'الأعراض وعلامات التحذير',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تذكير بأشياء ظهرت لي شخصيًا في الماضي',
        'female': 'تذكير بأشياء ظهرت لي شخصيًا في الماضي',
        'other': 'تذكير بأشياء ظهرت لي شخصيًا في الماضي',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تحتاج إلى مساعدة؟ إليك بعض الاقتراحات',
        'female': 'تحتاجين إلى مساعدة؟ إليكِ بعض الاقتراحات',
        'other': 'بحاجة إلى مساعدة؟ هذه بعض الاقتراحات',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'انقر لإضافة خيارات تناسب خطتك الشخصية',
        'female': 'انقري لإضافة خيارات تناسب خطتكِ الشخصية',
        'other': 'انقر لإضافة خيارات تناسب خطتك الشخصية',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما الذي يمكنني فعله لمساعدة نفسي على تحقيق التوازن والحفاظ على نمط حياة صحي (أدوات العافية) - الأدوية الشخصية',
        'female': 'ما الذي يمكنني فعله لمساعدة نفسي على تحقيق التوازن والحفاظ على نمط حياة صحي (أدوات العافية) - الأدوية الشخصية',
        'other': 'ما الذي يمكنني فعله لمساعدة نفسي على تحقيق التوازن والحفاظ على نمط حياة صحي (أدوات العافية) - الأدوية الشخصية',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما الذي يساعدني على تحسين حالتي المزاجية والاسترخاء والشعور بقدر أقل من التوتر؟\nأساليب وقائية يومية، وحتى زيادة الجرعات في حالات الطوارئ.',
        'female': 'ما الذي يساعدني على تحسين حالتي المزاجية والاسترخاء والشعور بقدر أقل من التوتر؟\nأساليب وقائية يومية، وحتى زيادة الجرعات في حالات الطوارئ.',
        'other': 'ما الذي يساعدني على تحسين حالتي المزاجية والاسترخاء والشعور بقدر أقل من التوتر؟\nأساليب وقائية يومية، وحتى زيادة الجرعات في حالات الطوارئ.',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تحتاج إلى مساعدة؟ إليك بعض الاقتراحات',
        'female': 'تحتاجين إلى مساعدة؟ إليكِ بعض الاقتراحات',
        'other': 'بحاجة إلى مساعدة؟ هذه بعض الاقتراحات',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'انقر لإضافة خيارات تناسب خطتك الشخصية',
        'female': 'انقري لإضافة خيارات تناسب خطتكِ الشخصية',
        'other': 'انقر لإضافة خيارات تناسب خطتك الشخصية',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الدعم والمساعدة من محيطي عندما أختبر علامات الإنذار المبكرة، وكيف أود أن أتلقى المساعدة',
        'female': 'الدعم والمساعدة من محيطي عندما أختبر علامات الإنذار المبكرة، وكيف أود أن أتلقى المساعدة',
        'other': 'الدعم والمساعدة من محيطي عندما أختبر علامات الإنذار المبكرة، وكيف أود أن أتلقى المساعدة',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الطرق التي يمكن أن يساعدني بها محيطي في التأقلم',
        'female': 'الطرق التي يمكن أن يساعدني بها محيطي في التأقلم',
        'other': 'الطرق التي يمكن أن يساعدني بها محيطي في التأقلم',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferMidTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تحتاج إلى مساعدة؟ إليك بعض الاقتراحات',
        'female': 'تحتاجين إلى مساعدة؟ إليكِ بعض الاقتراحات',
        'other': 'بحاجة إلى مساعدة؟ هذه بعض الاقتراحات',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferMidSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'انقر لإضافة خيارات تناسب خطتك الشخصية',
        'female': 'انقري لإضافة خيارات تناسب خطتكِ الشخصية',
        'other': 'انقر لإضافة خيارات تناسب خطتك الشخصية',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما الذي سيساعدني على جعل الوضع والبيئة أكثر أمانًا بالنسبة لي',
        'female':
            'ما الذي سيساعدني على جعل الوضع والبيئة أكثر أمانًا بالنسبة لي',
        'other':
            'ما الذي سيساعدني على جعل الوضع والبيئة أكثر أمانًا بالنسبة لي',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'خطوات يمكنني اتخاذها لجعل وضعي وبيئتي أكثر أمانًا',
        'female': 'خطوات يمكنني اتخاذها لجعل وضعي وبيئتي أكثر أمانًا',
        'other': 'خطوات يمكنني اتخاذها لجعل وضعي وبيئتي أكثر أمانًا',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الأحلام والطموحات والأهداف',
        'female': 'الأحلام والطموحات والأهداف',
        'other': 'الأحلام والطموحات والأهداف',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أحلام وأهداف أريد تحقيقها',
        'female': 'أحلام وأهداف أريد تحقيقها',
        'other': 'أحلام وأهداف أريد تحقيقها',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsAddOwn(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إضافة حلم أو هدف شخصي خاص بي...',
        'female': 'إضافة حلم أو هدف شخصي خاص بي...',
        'other': 'إضافة حلم أو هدف شخصي خاص بي...',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'كتابة كتاب ونشره',
        'female': 'كتابة كتاب ونشره',
        'other': 'كتابة كتاب ونشره',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تعلّم لغة جديدة',
        'female': 'تعلّم لغة جديدة',
        'other': 'تعلّم لغة جديدة',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التحليق بمنطاد هوائي',
        'female': 'التحليق بمنطاد هوائي',
        'other': 'التحليق بمنطاد هوائي',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الجري في ماراثون أو نصف ماراثون',
        'female': 'الجري في ماراثون أو نصف ماراثون',
        'other': 'الجري في ماراثون أو نصف ماراثون',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الجري لمسافة 5 كيلومترات',
        'female': 'الجري لمسافة 5 كيلومترات',
        'other': 'الجري لمسافة 5 كيلومترات',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'بدء مشروعي الخاص',
        'female': 'بدء مشروعي الخاص',
        'other': 'بدء مشروعي الخاص',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تعلّم العزف على آلة موسيقية',
        'female': 'تعلّم العزف على آلة موسيقية',
        'other': 'تعلّم العزف على آلة موسيقية',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التطوّع بانتظام من أجل قضية تهمّني',
        'female': 'التطوّع بانتظام من أجل قضية تهمّني',
        'other': 'التطوّع بانتظام من أجل قضية تهمّني',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'السفر إلى وجهة أحلامي في العالم',
        'female': 'السفر إلى وجهة أحلامي في العالم',
        'other': 'السفر إلى وجهة أحلامي في العالم',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إتمام درجة أكاديمية أو برنامج للحصول على شهادة',
        'female': 'إتمام درجة أكاديمية أو برنامج للحصول على شهادة',
        'other': 'إتمام درجة أكاديمية أو برنامج للحصول على شهادة',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'مسامحة شخص آذاني',
        'female': 'مسامحة شخص آذاني',
        'other': 'مسامحة شخص آذاني',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شراء منزلي الخاص',
        'female': 'شراء منزلي الخاص',
        'other': 'شراء منزلي الخاص',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إلقاء محاضرة أمام جمهور',
        'female': 'إلقاء محاضرة أمام جمهور',
        'other': 'إلقاء محاضرة أمام جمهور',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'القفز بالمظلة',
        'female': 'القفز بالمظلة',
        'other': 'القفز بالمظلة',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تعلّم ركوب الأمواج',
        'female': 'تعلّم ركوب الأمواج',
        'other': 'تعلّم ركوب الأمواج',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تبنّي حيوان أليف',
        'female': 'تبنّي حيوان أليف',
        'other': 'تبنّي حيوان أليف',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إنشاء بودكاست أو مدونة',
        'female': 'إنشاء بودكاست أو مدونة',
        'other': 'إنشاء بودكاست أو مدونة',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'زراعة حديقتي الخاصة والعناية بها',
        'female': 'زراعة حديقتي الخاصة والعناية بها',
        'other': 'زراعة حديقتي الخاصة والعناية بها',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الحصول على رخصة لقيادة دراجة نارية أو قارب',
        'female': 'الحصول على رخصة لقيادة دراجة نارية أو قارب',
        'other': 'الحصول على رخصة لقيادة دراجة نارية أو قارب',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الحصول على رخصة قيادة',
        'female': 'الحصول على رخصة قيادة',
        'other': 'الحصول على رخصة قيادة',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التغلّب على أكبر مخاوفي',
        'female': 'التغلّب على أكبر مخاوفي',
        'other': 'التغلّب على أكبر مخاوفي',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'رؤية الشفق القطبي',
        'female': 'رؤية الشفق القطبي',
        'other': 'رؤية الشفق القطبي',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تكوين أسرة أو توسيعها',
        'female': 'تكوين أسرة أو توسيعها',
        'other': 'تكوين أسرة أو توسيعها',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ابتكار اختراع أو تطوير تطبيق أو الحصول على براءة اختراع',
        'female': 'ابتكار اختراع أو تطوير تطبيق أو الحصول على براءة اختراع',
        'other': 'ابتكار اختراع أو تطوير تطبيق أو الحصول على براءة اختراع',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'المشاركة في ورشة فيباسانا أو خلوة صامتة',
        'female': 'المشاركة في ورشة فيباسانا أو خلوة صامتة',
        'other': 'المشاركة في ورشة فيباسانا أو خلوة صامتة',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'كتابة أغنية أو عمل موسيقي',
        'female': 'كتابة أغنية أو عمل موسيقي',
        'other': 'كتابة أغنية أو عمل موسيقي',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تنظيم تجمع عائلي أو اجتماعي كبير',
        'female': 'تنظيم تجمع عائلي أو اجتماعي كبير',
        'other': 'تنظيم تجمع عائلي أو اجتماعي كبير',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تعلّم إعداد وجبة فاخرة',
        'female': 'تعلّم إعداد وجبة فاخرة',
        'other': 'تعلّم إعداد وجبة فاخرة',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تحقيق الاستقلال المالي',
        'female': 'تحقيق الاستقلال المالي',
        'other': 'تحقيق الاستقلال المالي',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'عرض أعمالي في معرض فني أو معرض للتصوير الفوتوغرافي',
        'female': 'عرض أعمالي في معرض فني أو معرض للتصوير الفوتوغرافي',
        'other': 'عرض أعمالي في معرض فني أو معرض للتصوير الفوتوغرافي',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التبرع بمبلغ كبير لجمعية غير ربحية',
        'female': 'التبرع بمبلغ كبير لجمعية غير ربحية',
        'other': 'التبرع بمبلغ كبير لجمعية غير ربحية',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن أغضب أقل',
        'female': 'أن أغضب أقل',
        'other': 'أن أغضب أقل',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'العثور على علاقة عاطفية',
        'female': 'العثور على علاقة عاطفية',
        'other': 'العثور على علاقة عاطفية',
      },
    );
    return '$_temp0';
  }

  @override
  String dreamsAndGoalsListNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'كسب مزيد من المال',
        'female': 'كسب مزيد من المال',
        'other': 'كسب مزيد من المال',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPagePhone(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'هاتف',
        'female': 'هاتف',
        'other': 'هاتف',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اسم',
        'female': 'اسم',
        'other': 'اسم',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'من هم الأشخاص الذين يدعمونني ويمكنني اللجوء إليهم إذا كنت في ضيق أو تراودني أفكار لإيذاء نفسي؟',
        'female': 'من هم الأشخاص الذين يدعمونني ويمكنني اللجوء إليهم إذا كنت في ضيق أو تراودني أفكار لإيذاء نفسي؟',
        'other': 'من هم الأشخاص الذين يدعمونني ويمكنني اللجوء إليهم إذا كنت في ضيق أو تراودني أفكار لإيذاء نفسي؟',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الأشخاص الذين يحبونني وسيساعدونني في تجاوز اللحظات الصعبة هم:',
        'female':
            'الأشخاص الذين يحبونني وسيساعدونني في تجاوز اللحظات الصعبة هم:',
        'other':
            'الأشخاص الذين يحبونني وسيساعدونني في تجاوز اللحظات الصعبة هم:',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageManualTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إضافة يدويًا',
        'female': 'إضافة يدويًا',
        'other': 'إضافة يدويًا',
      },
    );
    return '$_temp0';
  }

  @override
  String phonesPageContactImportTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إضافة من قائمة جهات الاتصال',
        'female': 'إضافة من قائمة جهات الاتصال',
        'other': 'إضافة من قائمة جهات الاتصال',
      },
    );
    return '$_temp0';
  }

  @override
  String saveButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'حفظ',
        'female': 'حفظ',
        'other': 'حفظ',
      },
    );
    return '$_temp0';
  }

  @override
  String closeButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إلغاء',
        'female': 'إلغاء',
        'other': 'إلغاء',
      },
    );
    return '$_temp0';
  }

  @override
  String nextButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'متابعة',
        'female': 'متابعة',
        'other': 'متابعة',
      },
    );
    return '$_temp0';
  }

  @override
  String showMoreButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'عرض المزيد',
        'female': 'عرض المزيد',
        'other': 'عرض المزيد',
      },
    );
    return '$_temp0';
  }

  @override
  String introductionFormLastPageNext(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إلى الاستبيان',
        'female': 'إلى الاستبيان',
        'other': 'إلى الاستبيان',
      },
    );
    return '$_temp0';
  }

  @override
  String saveAndQuitButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إلى القائمة',
        'female': 'إلى القائمة',
        'other': 'إلى القائمة',
      },
    );
    return '$_temp0';
  }

  @override
  String confirmButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تأكيد',
        'female': 'تأكيد',
        'other': 'تأكيد',
      },
    );
    return '$_temp0';
  }

  @override
  String deleteButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'حذف',
        'female': 'حذف',
        'other': 'حذف',
      },
    );
    return '$_temp0';
  }

  @override
  String menu(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'القائمة',
        'female': 'القائمة',
        'other': 'القائمة',
      },
    );
    return '$_temp0';
  }

  @override
  String notifications(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تذكيرات',
        'female': 'تذكيرات',
        'other': 'تذكيرات',
      },
    );
    return '$_temp0';
  }

  @override
  String home(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الرئيسية',
        'female': 'الرئيسية',
        'other': 'الرئيسية',
      },
    );
    return '$_temp0';
  }

  @override
  String skipButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تخطي',
        'female': 'تخطي',
        'other': 'تخطي',
      },
    );
    return '$_temp0';
  }

  @override
  String select(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اختيار',
        'female': 'اختيار',
        'other': 'اختيار',
      },
    );
    return '$_temp0';
  }

  @override
  String backButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'رجوع',
        'female': 'رجوع',
        'other': 'رجوع',
      },
    );
    return '$_temp0';
  }

  @override
  String dialButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اتصال',
        'female': 'اتصال',
        'other': 'اتصال',
      },
    );
    return '$_temp0';
  }

  @override
  String yourContacts(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'جهات الاتصال الخاصة بك',
        'female': 'جهات الاتصال الخاصة بكِ',
        'other': 'جهات الاتصال الخاصة بك',
      },
    );
    return '$_temp0';
  }

  @override
  String emergencyNumbers(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أرقام الطوارئ',
        'female': 'أرقام الطوارئ',
        'other': 'أرقام الطوارئ',
      },
    );
    return '$_temp0';
  }

  @override
  String get sosShareLocation => 'مشاركة الموقع';

  @override
  String get sosShareLocationTooltip => 'مشاركة موقعك الحالي';

  @override
  String get sosShareLocationMessage => 'أنا هنا وأحتاج إلى مساعدتك.';

  @override
  String get sosShareLocationUnavailable => 'تعذّر الحصول على موقعك الحالي.';

  @override
  String get sosShareLocationServicesDisabled =>
      'تعذّر الحصول على موقعك الحالي. يُرجى تفعيل خدمات الموقع.';

  @override
  String get sosShareLocationShareFailed =>
      'تعذّر مشاركة رسالة طلب المساعدة الخاصة بك. يُرجى المحاولة مرة أخرى.';

  @override
  String get personalPlanShareFailed =>
      'تعذّر مشاركة خطتك الشخصية. يُرجى المحاولة مرة أخرى.';

  @override
  String get sosShareMessage => 'مشاركة رسالة الاستغاثة';

  @override
  String get sosShareMessageTooltip => 'مشاركة رسالة طلب المساعدة';

  @override
  String get sosSharePersonalPlan => 'مشاركة الخطة الشخصية أثناء الأزمة';

  @override
  String get sosDeliveryOptionsTitle => 'خيارات الإرسال';

  @override
  String get sosDeliveryChooseApp => 'اختيار تطبيق';

  @override
  String get sosDeliverySendToContact => 'إرسال إلى جهة اتصال شخصية';

  @override
  String get sosDeliveryOpenMapApp => 'فتح في تطبيق خرائط';

  @override
  String get sosDeliveryContactPickerTitle => 'اختيار جهة اتصال شخصية';

  @override
  String get sosDeliveryNoContactsMessage =>
      'لا توجد جهات اتصال شخصية. أضف جهة اتصال لإرسال رسالة استغاثة مباشرةً.';

  @override
  String get sosDeliveryContactsNeedAttention =>
      'يجب تحديث جهات الاتصال المحفوظة قبل أن يمكن استخدامها لإرسال رسالة استغاثة.';

  @override
  String sosDeliveryMethodTitle(String contact) {
    return 'طريقة الإرسال إلى $contact';
  }

  @override
  String get sosDeliverySms => 'رسالة نصية (SMS)';

  @override
  String get sosDeliveryWhatsAppInternationalNumber =>
      'للإرسال عبر واتساب، اختر رمز الدولة وأدخل رقم الهاتف الكامل.';

  @override
  String get contactPhoneCountryCodeHint =>
      'اختر رمز الدولة؛ وسيتم حفظه مع رقم الهاتف المحلي.';

  @override
  String get sosDeliveryEditContacts => 'تعديل جهات الاتصال';

  @override
  String phonePageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنت لست وحدك! إذا كنت في محنة الآن، يرجى التواصل مع إحدى جهات الاتصال المذكورة هنا',
        'female': 'أنتِ لستِ وحدكِ! إذا كنتِ في محنة الآن، يرجى التواصل مع إحدى جهات الاتصال المذكورة هنا',
        'other': 'أنت لست وحدك! إذا كنت في محنة الآن، يرجى التواصل مع إحدى جهات الاتصال المذكورة هنا',
      },
    );
    return '$_temp0';
  }

  @override
  String get whatsApp => 'واتساب';

  @override
  String get thanks => 'شكرًا';

  @override
  String get trait => 'سمة';

  @override
  String get link => 'رابط إلى الموقع';

  @override
  String get gallery => 'معرض';

  @override
  String get camera => 'كاميرا';

  @override
  String addImageButton(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إضافة صورة',
        'female': 'إضافة صورة',
        'other': 'إضافة صورة',
      },
    );
    return '$_temp0';
  }

  @override
  String addImageTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'من أين تضيف',
        'female': 'من أين تضيفين',
        'other': 'من أين تضيف',
      },
    );
    return '$_temp0';
  }

  @override
  String feelGoodTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'صور مشجعة وملهمة',
        'female': 'صور مشجعة وملهمة',
        'other': 'صور مشجعة وملهمة',
      },
    );
    return '$_temp0';
  }

  @override
  String feelGoodSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'يوصى بإضافة صور مشجعة وملهمة ومبهجة. صور مبتسمة للعائلة والأصدقاء والهوايات والرحلات الناجحة والمزيد',
        'female': 'يوصى بإضافة صور مشجعة وملهمة ومبهجة. صور مبتسمة للعائلة والأصدقاء والهوايات والرحلات الناجحة والمزيد',
        'other': 'يوصى بإضافة صور مشجعة وملهمة ومبهجة. صور مبتسمة للعائلة والأصدقاء والهوايات والرحلات الناجحة والمزيد',
      },
    );
    return '$_temp0';
  }

  @override
  String get male => 'ذكر';

  @override
  String get notWillingToSay => 'أفضل عدم الإفصاح';

  @override
  String get noPermissionAllowedText => 'لم يتم منح الإذن';

  @override
  String get female => 'أنثى';

  @override
  String get nonBinary => 'غير ثنائي';

  @override
  String showAll(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إظهار الكل',
        'female': 'إظهار الكل',
        'other': 'إظهار الكل',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationPageHeader(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أضف تذكيرًا لاستخدام Living Positively.',
        'female': 'أضيفي تذكيرًا لاستخدام Living Positively.',
        'other': 'إضافة تذكير لاستخدام Living Positively.',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationSetTimeText(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'جدولة تذكير للوقت المحدد',
        'female': 'جدولة تذكير للوقت المحدد',
        'other': 'جدولة تذكير للوقت المحدد',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationShowExampleNotification(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'عرض مثال للتذكير',
        'female': 'عرض مثال للتذكير',
        'other': 'عرض مثال للتذكير',
      },
    );
    return '$_temp0';
  }

  @override
  String notificationCancelNotification(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إلغاء الإشعار الحالي',
        'female': 'إلغاء الإشعار الحالي',
        'other': 'إلغاء الإشعار الحالي',
      },
    );
    return '$_temp0';
  }

  @override
  String finishedDownloading(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'انتهى التنزيل',
        'female': 'انتهى التنزيل',
        'other': 'انتهى التنزيل',
      },
    );
    return '$_temp0';
  }

  @override
  String downloadFailed(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'فشل التنزيل',
        'female': 'فشل التنزيل',
        'other': 'فشل التنزيل',
      },
    );
    return '$_temp0';
  }

  @override
  String selectLanguage(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اختر اللغة',
        'female': 'اختاري اللغة',
        'other': 'اختر/ي اللغة',
      },
    );
    return '$_temp0';
  }

  @override
  String get validateEmpty => 'لا يمكن أن يكون الحقل فارغًا';

  @override
  String get moreVideos => 'مقاطع فيديو إضافية';

  @override
  String get noVideosAvailableForLocale =>
      'لا توجد مقاطع فيديو متاحة للغتك، نعتذر.';

  @override
  String get confirmResetTitle => 'هل أنت متأكد؟';

  @override
  String get shareRoutineMessage =>
      'هذه هي خطتي الشخصية التي تساعدني على الحفاظ على سلامتي. أرسلها إليك لأنني أرى أن لك دورًا فيها أيضًا. آمل أن يكون ذلك مناسبًا لك. سأقدّر كثيرًا موافقتك على المشاركة فيها عند الحاجة. شكرًا جزيلًا مقدمًا، وأتطلع إلى ردك.';

  @override
  String get shareOptions => 'خيارات المشاركة';

  @override
  String get shareFile => 'مشاركة ملف الخطة الشخصية';

  @override
  String get shareRoutine => 'مشاركة النص لإشراك الداعمين';

  @override
  String get shareEmergency => 'مشاركة النص في حالات الأزمات';

  @override
  String get shareEmergencyMessage =>
      'أنا لست بخير وأحتاج إلى المساعدة. سأقدّر دعمك في تفعيل خطتي الشخصية. شكرًا لك مقدمًا.';

  @override
  String get informationCollectionDisclaimer =>
      'المعلومات التي يتم جمعها:\n\nيقوم التطبيق فقط بجمع البيانات مجهولة المصدر والإحصائية لغرض التحليل وتحسين الخدمة. لا يمكن لهذه البيانات تحديد أي مستخدم فردي. ومن بين البيانات التي يتم جمعها:\n• بيانات استخدام التطبيق العامة (على سبيل المثال، الصفحات التي تم عرضها، وتكرار الاستخدام).\n• معلومات فنية عن الجهاز والنظام (نوع الجهاز، إصدار نظام التشغيل).\n• بيانات الموقع مجهولة المصدر - يتم جمعها فقط لتحليل الاتجاهات وأنماط الاستخدام، دون الارتباط بأي مستخدم يمكن تحديده.';

  @override
  String get addingContactDisclaimer =>
      'نحن لا نحفظ جهات الاتصال الخاصة بك، فهي لاستخدامك الشخصي فقط.';

  @override
  String notifyOnscheduledNotification(Object time) {
    return 'تم ضبط التذكير على $time';
  }

  @override
  String newTraitOrThanks(Object item) {
    return 'عنصر جديد: $item';
  }

  @override
  String todoListName(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'مجلة الامتنان',
        'female': 'مجلة الامتنان',
        'other': 'مجلة الامتنان',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما سيساعدني الآن، حتى الخطوات الصغيرة هي تقدّم',
        'female': 'ما سيساعدني الآن، حتى الخطوات الصغيرة هي تقدّم',
        'other': 'ما سيساعدني الآن، حتى الخطوات الصغيرة هي تقدّم',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لديّ نقاط قوة',
        'female': 'لديّ نقاط قوة',
        'other': 'لديّ نقاط قوة',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لقد واجهتُ تحديات من قبل',
        'female': 'لقد واجهتُ تحديات من قبل',
        'other': 'لقد واجهتُ تحديات من قبل',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'يتغيّر المزاج مثل الطقس، وليس ثابتًا',
        'female': 'يتغيّر المزاج مثل الطقس، وليس ثابتًا',
        'other': 'يتغيّر المزاج مثل الطقس، وليس ثابتًا',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'المشاعر عابرة ومتغيّرة',
        'female': 'المشاعر عابرة ومتغيّرة',
        'other': 'المشاعر عابرة ومتغيّرة',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا قادر',
        'female': 'أنا قادرة',
        'other': 'أنا قادر',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لديّ القوة',
        'female': 'لديّ القوة',
        'other': 'لديّ القوة',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا أتعلّم الاسترخاء',
        'female': 'أنا أتعلّم الاسترخاء',
        'other': 'أنا أتعلّم الاسترخاء',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'بعد الانخفاضات يأتي الصعود',
        'female': 'بعد الانخفاضات يأتي الصعود',
        'other': 'بعد الانخفاضات يأتي الصعود',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لا بأس في البكاء',
        'female': 'لا بأس في البكاء',
        'other': 'لا بأس في البكاء',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على المساعدة',
        'female': 'شكرًا على المساعدة',
        'other': 'شكرًا على المساعدة',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'خذ لحظة لتبتسم',
        'female': 'خذي لحظة لتبتسمي',
        'other': 'خذ لحظة لتبتسم',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تذكّر أن تتنفس',
        'female': 'تذكّري أن تتنفسي',
        'other': 'تذكّر أن تتنفس',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الروتين يخلق الاستقرار',
        'female': 'الروتين يخلق الاستقرار',
        'other': 'الروتين يخلق الاستقرار',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الحركة تُخفّف التوتر',
        'female': 'الحركة تُخفّف التوتر',
        'other': 'الحركة تُخفّف التوتر',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لا بأس في طلب المساعدة',
        'female': 'لا بأس في طلب المساعدة',
        'other': 'لا بأس في طلب المساعدة',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لا بأس ألا تكون بخير',
        'female': 'لا بأس ألا تكوني بخير',
        'other': 'لا بأس ألا تكون بخير',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'حافظ على الوتيرة المناسبة لك',
        'female': 'حافظي على الوتيرة المناسبة لكِ',
        'other': 'حافظ على الوتيرة المناسبة لك',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما الذي يمنحك القوة للاستمرار؟',
        'female': 'ما الذي يمنحكِ القوة للاستمرار؟',
        'other': 'ما الذي يمنحك القوة للاستمرار؟',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا قادر على تجاوز تحدياتي',
        'female': 'أنا قادرة على تجاوز تحدياتي',
        'other': 'أنا قادر على تجاوز تحدياتي',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا قادر على تهدئة جسدي وعقلي',
        'female': 'أنا قادرة على تهدئة جسدي وعقلي',
        'other': 'أنا قادر على تهدئة جسدي وعقلي',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لديّ التعاطف مع الذات',
        'female': 'لديّ التعاطف مع الذات',
        'other': 'لديّ التعاطف مع الذات',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا قويّ وقادر',
        'female': 'أنا قويّة وقادرة',
        'other': 'أنا قويّ وقادر',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا أتعلّم قبول نفسي',
        'female': 'أنا أتعلّم قبول نفسي',
        'other': 'أنا أتعلّم قبول نفسي',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا أقبل نفسي كما أنا',
        'female': 'أنا أقبل نفسي كما أنا',
        'other': 'أنا أقبل نفسي كما أنا',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أتعلّم أن ألاحظ صفاتي الإيجابية',
        'female': 'أتعلّم أن ألاحظ صفاتي الإيجابية',
        'other': 'أتعلّم أن ألاحظ صفاتي الإيجابية',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أتعرّف على مشاعري وأسمح لها بالمرور',
        'female': 'أتعرّف على مشاعري وأسمح لها بالمرور',
        'other': 'أتعرّف على مشاعري وأسمح لها بالمرور',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'يمكن للمشاعر أن تتغيّر بشكل طبيعي',
        'female': 'يمكن للمشاعر أن تتغيّر بشكل طبيعي',
        'other': 'يمكن للمشاعر أن تتغيّر بشكل طبيعي',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الحديث الإيجابي عن النفس يُعزّز احترام الذات',
        'female': 'الحديث الإيجابي عن النفس يُعزّز احترام الذات',
        'other': 'الحديث الإيجابي عن النفس يُعزّز احترام الذات',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الممارسة اليومية تؤدي إلى التحسّن',
        'female': 'الممارسة اليومية تؤدي إلى التحسّن',
        'other': 'الممارسة اليومية تؤدي إلى التحسّن',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنت لست وحدك!',
        'female': 'أنتِ لستِ وحدكِ!',
        'other': 'أنت لست وحدك!',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الممارسة اليومية تُحسّن مزاجي، والاستمرار يستحق كل هذا العناء',
        'female':
            'الممارسة اليومية تُحسّن مزاجي، والاستمرار يستحق كل هذا العناء',
        'other':
            'الممارسة اليومية تُحسّن مزاجي، والاستمرار يستحق كل هذا العناء',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا ذو قيمة',
        'female': 'أنا ذات قيمة',
        'other': 'أنا ذو قيمة',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا أؤمن بقدراتي',
        'female': 'أنا أؤمن بقدراتي',
        'other': 'أنا أؤمن بقدراتي',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo34(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا أستحق ذلك',
        'female': 'أنا أستحق ذلك',
        'other': 'أنا أستحق ذلك',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo35(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا أعمل على الشعور بالتحسّن',
        'female': 'أنا أعمل على الشعور بالتحسّن',
        'other': 'أنا أعمل على الشعور بالتحسّن',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo36(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الحياة تستحقّ العناء',
        'female': 'الحياة تستحقّ العناء',
        'other': 'الحياة تستحقّ العناء',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo37(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تشير الدراسات إلى أن الأفكار تؤثر على المشاعر',
        'female': 'تشير الدراسات إلى أن الأفكار تؤثر على المشاعر',
        'other': 'تشير الدراسات إلى أن الأفكار تؤثر على المشاعر',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo38(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا أستحقّ أن أكون سعيدًا',
        'female': 'أنا أستحقّ أن أكون سعيدةً',
        'other': 'أنا أستحقّ أن أكون سعيدًا',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo39(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أستطيع وسأفعل',
        'female': 'أستطيع وسأفعل',
        'other': 'أستطيع وسأفعل',
      },
    );
    return '$_temp0';
  }

  @override
  String inspirationalQuotesNo40(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنت عظيم كما أنت',
        'female': 'أنتِ عظيمة كما أنتِ',
        'other': 'أنت عظيم كما أنت',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على اللحظات الأسهل',
        'female': 'شكرًا على اللحظات الأسهل',
        'other': 'شكرًا على اللحظات الأسهل',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على وجبة جيدة',
        'female': 'شكرًا على وجبة جيدة',
        'other': 'شكرًا على وجبة جيدة',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على القدرة على التدريب',
        'female': 'شكرًا على القدرة على التدريب',
        'other': 'شكرًا على القدرة على التدريب',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على محادثة جيدة',
        'female': 'شكرًا على محادثة جيدة',
        'other': 'شكرًا على محادثة جيدة',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على النوم الجيد',
        'female': 'شكرًا على النوم الجيد',
        'other': 'شكرًا على النوم الجيد',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على النجاح',
        'female': 'شكرًا على النجاح',
        'other': 'شكرًا على النجاح',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على قضاء الوقت مع...',
        'female': 'شكرًا على قضاء الوقت مع...',
        'other': 'شكرًا على قضاء الوقت مع...',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على الطقس',
        'female': 'شكرًا على الطقس',
        'other': 'شكرًا على الطقس',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على وجود منزل',
        'female': 'شكرًا على وجود منزل',
        'other': 'شكرًا على وجود منزل',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على الصحة الجيدة',
        'female': 'شكرًا على الصحة الجيدة',
        'other': 'شكرًا على الصحة الجيدة',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على العائلة',
        'female': 'شكرًا على العائلة',
        'other': 'شكرًا على العائلة',
      },
    );
    return '$_temp0';
  }

  @override
  String thanksListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'شكرًا على الأصدقاء',
        'female': 'شكرًا على الأصدقاء',
        'other': 'شكرًا على الأصدقاء',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أعرف كيف أطلب المساعدة',
        'female': 'أعرف كيف أطلب المساعدة',
        'other': 'أعرف كيف أطلب المساعدة',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا ودود',
        'female': 'أنا ودودة',
        'other': 'أنا ودود',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا صديق جيد',
        'female': 'أنا صديقة جيدة',
        'other': 'أنا صديق جيد',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا على استعداد لبذل الجهد',
        'female': 'أنا على استعداد لبذل الجهد',
        'other': 'أنا على استعداد لبذل الجهد',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا مبدع',
        'female': 'أنا مبدعة',
        'other': 'أنا مبدع',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا قادر',
        'female': 'أنا قادرة',
        'other': 'أنا قادر',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لديّ نقاط قوة',
        'female': 'لديّ نقاط قوة',
        'other': 'لديّ نقاط قوة',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أعرف كيف أقود',
        'female': 'أعرف كيف أقود',
        'other': 'أعرف كيف أقود',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا منفتح على التجارب',
        'female': 'أنا منفتحة على التجارب',
        'other': 'أنا منفتح على التجارب',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لديّ المثابرة والصبر',
        'female': 'لديّ المثابرة والصبر',
        'other': 'لديّ المثابرة والصبر',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا صبور',
        'female': 'أنا صبورة',
        'other': 'أنا صبور',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا رياضي',
        'female': 'أنا رياضية',
        'other': 'أنا رياضي',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا قادر',
        'female': 'أنا قادرة',
        'other': 'أنا قادر',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا جيد في التنظيم',
        'female': 'أنا جيدة في التنظيم',
        'other': 'أنا جيد في التنظيم',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أعرف كيف ألعب',
        'female': 'أعرف كيف ألعب',
        'other': 'أعرف كيف ألعب',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أعرف كيف أطبخ',
        'female': 'أعرف كيف أطبخ',
        'other': 'أعرف كيف أطبخ',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا أب جيد',
        'female': 'أنا أم جيدة',
        'other': 'أعتني بأبنائي بمحبة ومسؤولية',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا قوي',
        'female': 'أنا قوية',
        'other': 'أنا قوي',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا ذكي',
        'female': 'أنا ذكية',
        'other': 'أنا ذكي',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا جميل',
        'female': 'أنا جميلة',
        'other': 'أنا جميل',
      },
    );
    return '$_temp0';
  }

  @override
  String traitsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أنا مضحك',
        'female': 'أنا مضحكة',
        'other': 'أنا مضحك',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'مشاهدة الأخبار',
        'female': 'مشاهدة الأخبار',
        'other': 'مشاهدة الأخبار',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التوتر مع المقربين مني',
        'female': 'التوتر مع المقربين مني',
        'other': 'التوتر مع المقربين مني',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الخلافات أو النزاعات المتعددة',
        'female': 'الخلافات أو النزاعات المتعددة',
        'other': 'الخلافات أو النزاعات المتعددة',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لقد واجهتُ تحديات من قبل',
        'female': 'لقد واجهتُ تحديات من قبل',
        'other': 'لقد واجهتُ تحديات من قبل',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الظلم والإجحاف وانعدام الإنصاف',
        'female': 'الظلم والإجحاف وانعدام الإنصاف',
        'other': 'الظلم والإجحاف وانعدام الإنصاف',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'البطالة',
        'female': 'البطالة',
        'other': 'البطالة',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'فقدان',
        'female': 'فقدان',
        'other': 'فقدان',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تسريح العمال والبطالة',
        'female': 'تسريح العمال والبطالة',
        'other': 'تسريح العمال والبطالة',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الحمل الزائد',
        'female': 'الحمل الزائد',
        'other': 'الحمل الزائد',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الشعور بالضيق المالي',
        'female': 'الشعور بالضيق المالي',
        'other': 'الشعور بالضيق المالي',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الإجهاد وتعدد المهام',
        'female': 'الإجهاد وتعدد المهام',
        'other': 'الإجهاد وتعدد المهام',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أمور غير مكتملة',
        'female': 'أمور غير مكتملة',
        'other': 'أمور غير مكتملة',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'نظام غذائي غير منتظم',
        'female': 'نظام غذائي غير منتظم',
        'other': 'نظام غذائي غير منتظم',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'حرب',
        'female': 'حرب',
        'other': 'حرب',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الشعور بالانغلاق على النفس',
        'female': 'الشعور بالانغلاق على النفس',
        'other': 'الشعور بالانغلاق على النفس',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الحرمان من النوم',
        'female': 'الحرمان من النوم',
        'other': 'الحرمان من النوم',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'فقدان أحد الأحبّاء',
        'female': 'فقدان أحد الأحبّاء',
        'other': 'فقدان أحد الأحبّاء',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'فقدان الاستقرار والروتين',
        'female': 'فقدان الاستقرار والروتين',
        'other': 'فقدان الاستقرار والروتين',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'عندما لا يكون لديّ الوقت لتفريغ الطاقة والغضب',
        'female': 'عندما لا يكون لديّ الوقت لتفريغ الطاقة والغضب',
        'other': 'عندما لا يكون لديّ الوقت لتفريغ الطاقة والغضب',
      },
    );
    return '$_temp0';
  }

  @override
  String difficultEventsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التحفيز الزائد، وعدم اليقين، والتحولات',
        'female': 'التحفيز الزائد، وعدم اليقين، والتحولات',
        'other': 'التحفيز الزائد، وعدم اليقين، والتحولات',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يساعدوني في مشاريع مشتركة ذات معنى',
        'female': 'أن يساعدوني في مشاريع مشتركة ذات معنى',
        'other': 'أن يساعدوني في مشاريع مشتركة ذات معنى',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يستوضحوا ما يحدث لي ويفكروا معي في طريقة للتعامل معه',
        'female': 'أن يستوضحوا ما يحدث لي ويفكروا معي في طريقة للتعامل معه',
        'other': 'أن يستوضحوا ما يحدث لي ويفكروا معي في طريقة للتعامل معه',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يُشركوني في العمل التعاوني',
        'female': 'أن يُشركوني في العمل التعاوني',
        'other': 'أن يُشركوني في العمل التعاوني',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يزوروني',
        'female': 'أن يزوروني',
        'other': 'أن يزوروني',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يدعوني لممارسة لعبة',
        'female': 'أن يدعوني لممارسة لعبة',
        'other': 'أن يدعوني لممارسة لعبة',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يدعوني إلى نشاط مشترك',
        'female': 'أن يدعوني إلى نشاط مشترك',
        'other': 'أن يدعوني إلى نشاط مشترك',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يشجعوني على النوم بما فيه الكفاية',
        'female': 'أن يشجعوني على النوم بما فيه الكفاية',
        'other': 'أن يشجعوني على النوم بما فيه الكفاية',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ألا أبقى وحيدًا',
        'female': 'ألا أبقى وحيدةً',
        'other': 'ألا أبقى وحيدًا',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يدعوني إلى تناول وجبة',
        'female': 'أن يدعوني إلى تناول وجبة',
        'other': 'أن يدعوني إلى تناول وجبة',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن أحصل على طعام مُغذٍّ',
        'female': 'أن أحصل على طعام مُغذٍّ',
        'other': 'أن أحصل على طعام مُغذٍّ',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن أطلب من شخص أثق به أن يبقى معي',
        'female': 'أن أطلب من شخص أثق به أن يبقى معي',
        'other': 'أن أطلب من شخص أثق به أن يبقى معي',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يدعوني إلى المشي أو التنزه أو ممارسة نشاط بدني',
        'female': 'أن يدعوني إلى المشي أو التنزه أو ممارسة نشاط بدني',
        'other': 'أن يدعوني إلى المشي أو التنزه أو ممارسة نشاط بدني',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن أتجنب الأماكن التي تجعلني أشعر بعدم الأمان',
        'female': 'أن أتجنب الأماكن التي تجعلني أشعر بعدم الأمان',
        'other': 'أن أتجنب الأماكن التي تجعلني أشعر بعدم الأمان',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن أحتفظ بكمية صغيرة فقط من أدويتي معي',
        'female': 'أن أحتفظ بكمية صغيرة فقط من أدويتي معي',
        'other': 'أن أحتفظ بكمية صغيرة فقط من أدويتي معي',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'والباقي أعهد به إلى شخص أثق به',
        'female': 'والباقي أعهد به إلى شخص أثق به',
        'other': 'والباقي أعهد به إلى شخص أثق به',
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
            'أن أطلب من شخص آخر أن يُبعد عني أي أشياء قد تُستخدم لإيذاء نفسي',
        'female':
            'أن أطلب من شخص آخر أن يُبعد عني أي أشياء قد تُستخدم لإيذاء نفسي',
        'other':
            'أن أطلب من شخص آخر أن يُبعد عني أي أشياء قد تُستخدم لإيذاء نفسي',
      },
    );
    return '$_temp0';
  }

  @override
  String makeSaferListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يسألوا عن حالي',
        'female': 'أن يسألوا عن حالي',
        'other': 'أن يسألوا عن حالي',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إبعاد السلاح الشخصي أو إيداعه',
        'female': 'إبعاد السلاح الشخصي أو إيداعه',
        'other': 'إبعاد السلاح الشخصي أو إيداعه',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'حفظ الأدوية في صندوق مقفل',
        'female': 'حفظ الأدوية في صندوق مقفل',
        'other': 'حفظ الأدوية في صندوق مقفل',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اختيار شخص ليحتفظ بأدويتي من أجلي',
        'female': 'اختيار شخص ليحتفظ بأدويتي من أجلي',
        'other': 'اختيار شخص ليحتفظ بأدويتي من أجلي',
      },
    );
    return '$_temp0';
  }

  @override
  String safeEnvironmentListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن يبقى أحد معي وألا أبقى وحيدًا',
        'female': 'أن يبقى أحد معي وألا أبقى وحيدةً',
        'other': 'أن يبقى أحد معي وألا أبقى وحيدًا',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اليقظة الذهنية',
        'female': 'اليقظة الذهنية',
        'other': 'اليقظة الذهنية',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'وقت منتظم للزوجين / للعلاقات الاجتماعية خلال الأسبوع',
        'female': 'وقت منتظم للزوجين / للعلاقات الاجتماعية خلال الأسبوع',
        'other': 'وقت منتظم للزوجين / للعلاقات الاجتماعية خلال الأسبوع',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'قائمة نقاط القوة والمزايا',
        'female': 'قائمة نقاط القوة والمزايا',
        'other': 'قائمة نقاط القوة والمزايا',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'مجلة الامتنان',
        'female': 'مجلة الامتنان',
        'other': 'مجلة الامتنان',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن أعبّر حين أجد من يستمع لي',
        'female': 'أن أعبّر حين أجد من يستمع لي',
        'other': 'أن أعبّر حين أجد من يستمع لي',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التمهّل ومحاولة عدم إثقال كاهلي',
        'female': 'التمهّل ومحاولة عدم إثقال كاهلي',
        'other': 'التمهّل ومحاولة عدم إثقال كاهلي',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الابتعاد عن المهام اليومية والشاشات',
        'female': 'الابتعاد عن المهام اليومية والشاشات',
        'other': 'الابتعاد عن المهام اليومية والشاشات',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'رؤية ضوء الشمس',
        'female': 'رؤية ضوء الشمس',
        'other': 'رؤية ضوء الشمس',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الخروج إلى الطبيعة',
        'female': 'الخروج إلى الطبيعة',
        'other': 'الخروج إلى الطبيعة',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الاستراحة',
        'female': 'الاستراحة',
        'other': 'الاستراحة',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'وقت هادئ لنفسي',
        'female': 'وقت هادئ لنفسي',
        'other': 'وقت هادئ لنفسي',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تنظيف الأسنان للحصول على إحساس منعش',
        'female': 'تنظيف الأسنان للحصول على إحساس منعش',
        'other': 'تنظيف الأسنان للحصول على إحساس منعش',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أو مضغ العلكة',
        'female': 'أو مضغ العلكة',
        'other': 'أو مضغ العلكة',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن أتلقى عناقًا من شخص أثق به',
        'female': 'أن أتلقى عناقًا من شخص أثق به',
        'other': 'أن أتلقى عناقًا من شخص أثق به',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أن أقول لنفسي: \"أنا مهم\"',
        'female': 'أن أقول لنفسي: \"أنا مهمة\"',
        'other': 'أن أقول لنفسي: \"أنا مهم\"',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'هناك أشخاص يحبونني',
        'female': 'هناك أشخاص يحبونني',
        'other': 'هناك أشخاص يحبونني',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التركيز على التنفس / الأحاسيس الجسدية',
        'female': 'التركيز على التنفس / الأحاسيس الجسدية',
        'other': 'التركيز على التنفس / الأحاسيس الجسدية',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أخذ قسط من الراحة بتغيير مكاني (على سبيل المثال، الانتقال إلى غرفة أخرى في المنزل)',
        'female': 'أخذ قسط من الراحة بتغيير مكاني (على سبيل المثال، الانتقال إلى غرفة أخرى في المنزل)',
        'other': 'أخذ قسط من الراحة بتغيير مكاني (على سبيل المثال، الانتقال إلى غرفة أخرى في المنزل)',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الذهاب في نزهة قصيرة بالخارج',
        'female': 'الذهاب في نزهة قصيرة بالخارج',
        'other': 'الذهاب في نزهة قصيرة بالخارج',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الخروج لاستنشاق هواء نقي (خارج المنزل أو حتى من الشرفة)',
        'female': 'الخروج لاستنشاق هواء نقي (خارج المنزل أو حتى من الشرفة)',
        'other': 'الخروج لاستنشاق هواء نقي (خارج المنزل أو حتى من الشرفة)',
      },
    );
    return '$_temp0';
  }

  @override
  String feelBetterListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'مشاهدة مقاطع قصيرة',
        'female': 'مشاهدة مقاطع قصيرة',
        'other': 'مشاهدة مقاطع قصيرة',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo0(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أفكار انتحارية',
        'female': 'أفكار انتحارية',
        'other': 'أفكار انتحارية',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo1(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'انخفاض تقدير الذات',
        'female': 'انخفاض تقدير الذات',
        'other': 'انخفاض تقدير الذات',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo2(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الشعور بأنني لا أهمّ',
        'female': 'الشعور بأنني لا أهمّ',
        'other': 'الشعور بأنني لا أهمّ',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo3(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الرغبة في الانزواء أو الاختباء أو الاختفاء',
        'female': 'الرغبة في الانزواء أو الاختباء أو الاختفاء',
        'other': 'الرغبة في الانزواء أو الاختباء أو الاختفاء',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo4(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التعب الشديد',
        'female': 'التعب الشديد',
        'other': 'التعب الشديد',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo5(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تراجع في القدرة على أداء المهام اليومية',
        'female': 'تراجع في القدرة على أداء المهام اليومية',
        'other': 'تراجع في القدرة على أداء المهام اليومية',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo6(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'فقدان أو نقص في الطاقة',
        'female': 'فقدان أو نقص في الطاقة',
        'other': 'فقدان أو نقص في الطاقة',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo7(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'القلق',
        'female': 'القلق',
        'other': 'القلق',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo8(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'انخفاض الرغبة الجنسية',
        'female': 'انخفاض الرغبة الجنسية',
        'other': 'انخفاض الرغبة الجنسية',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo9(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اللامبالاة أو عدم الاكتراث',
        'female': 'اللامبالاة أو عدم الاكتراث',
        'other': 'اللامبالاة أو عدم الاكتراث',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo10(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الحساسية المفرطة',
        'female': 'الحساسية المفرطة',
        'other': 'الحساسية المفرطة',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo11(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'لوم الذات',
        'female': 'لوم الذات',
        'other': 'لوم الذات',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo12(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'زيادة وتصاعد في التسوّق',
        'female': 'زيادة وتصاعد في التسوّق',
        'other': 'زيادة وتصاعد في التسوّق',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo13(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'إهمال الذات',
        'female': 'إهمال الذات',
        'other': 'إهمال الذات',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo14(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الثقة المفرطة',
        'female': 'الثقة المفرطة',
        'other': 'الثقة المفرطة',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo15(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'القيام بأدنى الحدّ الأدنى - وحتى ذلك بجهد كبير',
        'female': 'القيام بأدنى الحدّ الأدنى - وحتى ذلك بجهد كبير',
        'other': 'القيام بأدنى الحدّ الأدنى - وحتى ذلك بجهد كبير',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo16(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ضعف الأداء',
        'female': 'ضعف الأداء',
        'other': 'ضعف الأداء',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo17(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'تسارع الأفكار في ذهني',
        'female': 'تسارع الأفكار في ذهني',
        'other': 'تسارع الأفكار في ذهني',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo18(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أفكار متسارعة وسريعة',
        'female': 'أفكار متسارعة وسريعة',
        'other': 'أفكار متسارعة وسريعة',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo19(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ضعف الثقة بالنفس',
        'female': 'ضعف الثقة بالنفس',
        'other': 'ضعف الثقة بالنفس',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo20(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'التردد',
        'female': 'التردد',
        'other': 'التردد',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo21(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'أفكار بطيئة ومشوّشة',
        'female': 'أفكار بطيئة ومشوّشة',
        'other': 'أفكار بطيئة ومشوّشة',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo22(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ازدياد الميل للاختلاط بالآخرين',
        'female': 'ازدياد الميل للاختلاط بالآخرين',
        'other': 'ازدياد الميل للاختلاط بالآخرين',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo23(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الانخراط الزائد مع الآخرين',
        'female': 'الانخراط الزائد مع الآخرين',
        'other': 'الانخراط الزائد مع الآخرين',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo24(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'كثرة التواجد في التجمعات',
        'female': 'كثرة التواجد في التجمعات',
        'other': 'كثرة التواجد في التجمعات',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo25(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'العزلة',
        'female': 'العزلة',
        'other': 'العزلة',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo26(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ملء كل لحظة من الوقت',
        'female': 'ملء كل لحظة من الوقت',
        'other': 'ملء كل لحظة من الوقت',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo27(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الخوف من البقاء وحيدًا',
        'female': 'الخوف من البقاء وحيدةً',
        'other': 'الخوف من البقاء وحيدًا',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo28(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الخوف من الفراغ',
        'female': 'الخوف من الفراغ',
        'other': 'الخوف من الفراغ',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo29(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الاستخدام المكثف للوسائط المختلفة',
        'female': 'الاستخدام المكثف للوسائط المختلفة',
        'other': 'الاستخدام المكثف للوسائط المختلفة',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo30(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ازدياد الصداع',
        'female': 'ازدياد الصداع',
        'other': 'ازدياد الصداع',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo31(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الإفراط في تناول الطعام',
        'female': 'الإفراط في تناول الطعام',
        'other': 'الإفراط في تناول الطعام',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo32(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'النوم غير المنتظم',
        'female': 'النوم غير المنتظم',
        'other': 'النوم غير المنتظم',
      },
    );
    return '$_temp0';
  }

  @override
  String distractionsListNo33(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الأرق أو النوم الخفيف',
        'female': 'الأرق أو النوم الخفيف',
        'other': 'الأرق أو النوم الخفيف',
      },
    );
    return '$_temp0';
  }

  @override
  String get aboutPage1 =>
      'يُعدّ \"Living Positively\" منصة مصممة لتعزيز المرونة النفسية، والمساعدة في التعامل مع الأزمات المرتبطة بأفكار انتحارية، وتشجيع الإدارة الذاتية، وإنشاء شبكة دعم شخصية، وتعزيز حياة أفضل وذات جودة أعلى. تم تطويرها من قِبل منظمة النادي التابعة لجمعية أميت.\n\nيستخدم هذا التطبيق أدوات من مجال علم النفس الإيجابي، وإدارة المرض والتعافي، وأبحاث الوقاية من الانتحار.\n\nيجمع البرنامج الشخصي بين خطة الوقاية من الانتكاس من دورة IMR (إدارة المرض والتعافي) بالإضافة إلى خطة السلامة من ستانلي وبراون.\n\nمصطلح \"قائمة الامتنان\" قدّمته لنا الدكتورة شيرلي يوفال يائير لمجلة الامتنان وتم نشره هنا بموافقتها.\n\nيتم تطوير المنتج بالتعاون والإثراء المتبادل مع الحاضنة الاجتماعية في التخنيون، بمساعدة فريق التطوير.';

  @override
  String get aboutPage2 =>
      'التطبيق مخصص للاستخدام الشخصي لتحسين المرونة النفسية وتقديم الدعم والمساعدة عند الحاجة في حالات الأزمات.\n\nلا يمكن للتطبيق، وليس مصممًا، أن يحلّ محلّ مقدمي خدمات الصحة النفسية المحترفين. ولا يحلّ محلّ التشخيص المهني أو العلاج النفسي. الغرض من الأدوات المتكاملة هو مساعدتك ومساعدة محيطك على تحسين نوعية الحياة وتقديم الدعم أثناء الأزمات.\n\nيمكنك استخدام التطبيق لأغراض الدعم الذاتي و/أو دمجه كجزء من عملية علاجية مع أحد المتخصصين. إذا كنت بحاجة إلى تشخيص أو علاج شخصي، فمن المهم استشارة معالج متخصص. استخدام التطبيق هو على مسؤوليتك الشخصية.\n\nللعلم: يتم تخزين بياناتك الشخصية في التطبيق على جهازك فقط! لا يقوم التطبيق بجمع أو نقل المعلومات الشخصية، ولن يتم استخدامها أبدًا. لديك خيار تحديد ما تريد مشاركته من الداخل، مثل الخطة الشخصية، التي يُنصح بمشاركتها مع شبكتك الاجتماعية المقربة و/أو المتخصصين العلاجيين. إذا كنت لا توافق على شروط الاستخدام، يرجى إلغاء تثبيت التطبيق.';

  @override
  String get aboutTitle1 => 'حول التطبيق والاعتمادات';

  @override
  String get aboutTitle2 => 'شروط الاستخدام والخصوصية';

  @override
  String aboutVersionLabel(String version) {
    return 'إصدار تطبيق Living Positively: $version';
  }

  @override
  String locationSelect(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'الرجاء تحديد موقعك:',
        'female': 'الرجاء تحديد موقعكِ:',
        'other': 'الرجاء تحديد موقعك:',
      },
    );
    return '$_temp0';
  }

  @override
  String get disclaimerText =>
      'التطبيق مصمم للاستخدام الشخصي لتحسين المرونة النفسية وتقديم الدعم في أوقات الأزمات.\n\nولا يمكن ولا يهدف إلى استبدال مقدمي خدمات الصحة النفسية المحترفين. ولا يحلّ محلّ التشخيص المهني أو العلاج النفسي. تهدف الأدوات المدمجة في التطبيق إلى مساعدتك ومساعدة محيطك في تحسين نوعية الحياة وتقديم الدعم خلال الأوقات الصعبة.\n\nيمكنك استخدام التطبيق لأغراض الدعم الذاتي و/أو كجزء من عملية علاجية مع مقدم خدمة محترف. إذا كنت بحاجة إلى تشخيص أو علاج شخصي، فمن المهم استشارة معالج متخصص. استخدام التطبيق هو على مسؤوليتك الشخصية.\n\nيرجى ملاحظة: يتم تخزين بياناتك الشخصية داخل التطبيق على جهازك فقط! لا يقوم التطبيق بجمع أو نقل أي معلومات شخصية، ولن يتم استخدام هذه البيانات أبدًا. لديك خيار تحديد ما تريد مشاركته، مثل خطتك الشخصية، والتي يمكن مشاركتها مع جهات الاتصال الاجتماعية الوثيقة و/أو المتخصصين العلاجيين.\n\nإذا كنت لا توافق على شروط الاستخدام، يرجى إزالة التطبيق. إذا قبلت هذه الشروط، يرجى النقر على زر \"قبول\".';

  @override
  String get shareButtonText => 'مشاركة';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String get shareAppMessage =>
      'هذا تطبيق LP (Living Positively). أستخدمه وأنصح به، ربما سيكون مفيدًا لك أيضًا.';

  @override
  String locationDisclaimer(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'يتم استخدام موقعك فقط لتخصيص أرقام SOS لبلدك.',
        'female': 'يتم استخدام موقعكِ فقط لتخصيص أرقام SOS لبلدكِ.',
        'other': 'يتم استخدام موقعك فقط لتخصيص أرقام SOS لبلدك.',
      },
    );
    return '$_temp0';
  }

  @override
  String callFailedMessage(String number) {
    return 'تعذّر فتح المتصل لـ $number';
  }

  @override
  String get couldNotOpenApp => 'تعذّر فتح التطبيق';

  @override
  String get copyNumberAction => 'نسخ الرقم';

  @override
  String get numberCopiedToast => 'تم نسخ الرقم';

  @override
  String emergencyCountryFallback(String country) {
    return 'تُعرض أرقام الطوارئ الافتراضية ($country). قد لا تعمل من موقعك الحالي.';
  }

  @override
  String get menuTooltip => 'القائمة';

  @override
  String get addItemTooltip => 'إضافة';

  @override
  String get scrollToBottomTooltip => 'الانتقال إلى أسفل القائمة';

  @override
  String get downloadPlanTooltip => 'تنزيل الخطة';

  @override
  String get sharePlanTooltip => 'مشاركة الخطة';

  @override
  String get refreshPersonalPlanTooltip => 'تحديث الخطة الشخصية';

  @override
  String get refreshQuoteTooltip => 'اقتباس جديد';

  @override
  String get dismissQuoteTooltip => 'إغلاق الاقتباس';

  @override
  String callContactTooltip(String contact) {
    return 'الاتصال بـ $contact';
  }

  @override
  String get editEntryTooltip => 'تعديل الإدخال';

  @override
  String get deleteEntryTooltip => 'حذف الإدخال';

  @override
  String get sosTooltip => 'SOS — جهات اتصال الطوارئ';

  @override
  String get asyncLoadingLabel => 'جارٍ التحميل';

  @override
  String get asyncErrorMessage => 'حدث خطأ ما';

  @override
  String get asyncRetryButton => 'إعادة المحاولة';

  @override
  String get journalEmptyGuidance => 'أضف أول ملاحظة امتنان عندما تكون جاهزًا.';

  @override
  String get positiveEmptyGuidance => 'أضف صفة واحدة تريد تذكرها اليوم.';

  @override
  String get confirmDeleteEntryTitle => 'هل تريد حذف هذا الإدخال؟';

  @override
  String get confirmDeleteEntryMessage => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get nameRequiredError => 'يرجى إدخال اسم.';

  @override
  String get contactNameRequiredError => 'يرجى إدخال اسم جهة الاتصال.';

  @override
  String get contactPhoneRequiredError => 'يرجى إدخال رقم هاتف.';

  @override
  String get contactPhoneInvalidError => 'يرجى إدخال رقم يمكن الاتصال به.';

  @override
  String get contactEditTooltip => 'تعديل جهة الاتصال';

  @override
  String get contactSaveTooltip => 'حفظ جهة الاتصال';

  @override
  String get contactCancelTooltip => 'إلغاء التعديل';

  @override
  String get contactDeleteTooltip => 'حذف جهة الاتصال';

  @override
  String get confirmDeleteContactTitle => 'هل تريد حذف جهة الاتصال؟';

  @override
  String get confirmDeleteContactMessage =>
      'ستتم إزالة التفاصيل من جهات اتصال الطوارئ.';

  @override
  String get quoteDismissedMessage => 'تم إغلاق الاقتباس.';

  @override
  String get quoteUndoAction => 'تراجع';

  @override
  String get quotesUnavailableMessage => 'لا يوجد اقتباس متاح الآن.';

  @override
  String get wellnessTranscriptTitle => 'النص المكتوب';

  @override
  String get wellnessVideoUnavailableMessage => 'هذا الفيديو غير متاح الآن.';

  @override
  String get wellnessVideoDataUnavailableMessage =>
      'لا يمكن عرض الفيديوهات الآن.';

  @override
  String get disclaimerPageTitle => 'تصريح';

  @override
  String get disclaimerSummary => 'راجع الشروط ووافق عليها للمتابعة.';

  @override
  String get disclaimerPurposeTitle => 'هدف التطبيق';

  @override
  String get disclaimerInformationTitle => 'المعلومات والخصوصية';

  @override
  String get disclaimerConsentTitle => 'الموافقة';

  @override
  String get disclaimerConsentMessage =>
      'إذا قبلت هذه الشروط، اضغط على تأكيد للمتابعة.';

  @override
  String get phoneContactDisclaimerSummary =>
      'يتم حفظ جهات الاتصال لاستخدامك الشخصي.';

  @override
  String get phoneContactDisclaimerMoreTooltip =>
      'معلومات حول حفظ جهات الاتصال';

  @override
  String get feelGoodDeleteTitle => 'هل تريد حذف الصورة؟';

  @override
  String get feelGoodDeleteMessage => 'ستتم إزالة الصورة من قسم الشعور الجيد.';

  @override
  String get feelGoodBackTooltip => 'العودة إلى الصور';

  @override
  String get feelGoodRotateTooltip => 'تدوير الصورة';

  @override
  String get feelGoodDownloadTooltip => 'تنزيل الصورة';

  @override
  String get feelGoodDeleteTooltip => 'حذف الصورة';

  @override
  String get confirmDeletePlanAnswerTitle => 'هل تريد حذف الإجابة؟';

  @override
  String get confirmDeletePlanAnswerMessage =>
      'ستتم إزالة الإجابة من خطتك الشخصية.';

  @override
  String get reminders => 'التذكيرات';

  @override
  String get myPlan => 'خطتي';

  @override
  String get traitsListTitle => 'السمات الإيجابية';

  @override
  String get gratitudeListTitle => 'قائمة الامتنان';

  @override
  String get myPlanSubTitle => 'أشياء ستجعلني أشعر بشكل أفضل الآن';

  @override
  String get warningSignsTitle => 'علامات التحذير لدي';

  @override
  String get warningSignsSubTitle =>
      'إذا ظهرت علامة تحذير، قم بتفعيل خطة السلامة الشخصية. أضف علامات التحذير الخاصة بك';

  @override
  String get addWarningSign => 'أضف علامة تحذير';

  @override
  String traitsSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'هنا أتألق. اقرأ يومياً',
        'female': 'هنا أتألق. اقرئي يومياً',
        'other': 'هنا أتألق. اقرأ/ي يومياً',
      },
    );
    return '$_temp0';
  }

  @override
  String gratitudeSubTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ما الذي أنا ممتن له اليوم',
        'female': 'ما الذي أنا ممتنة له اليوم',
        'other': 'ما الذي أنا ممتن/ة له اليوم',
      },
    );
    return '$_temp0';
  }

  @override
  String get ourSuggestion => 'اقتراحنا';

  @override
  String deepBreathSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'خذ نفساً عميقاً',
        'female': 'خذي نفساً عميقاً',
        'other': 'خذ/ي نفساً عميقاً',
      },
    );
    return '$_temp0';
  }

  @override
  String stretchBodySuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'قم بتمديد جسمك',
        'female': 'قومي بتمديد جسمك',
        'other': 'قم/قومي بتمديد جسمك',
      },
    );
    return '$_temp0';
  }

  @override
  String drinkWaterSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'اشرب بعض الماء',
        'female': 'اشربي بعض الماء',
        'other': 'اشرب/ي بعض الماء',
      },
    );
    return '$_temp0';
  }

  @override
  String shortBreakSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'خذ استراحة قصيرة',
        'female': 'خذي استراحة قصيرة',
        'other': 'خذ/ي استراحة قصيرة',
      },
    );
    return '$_temp0';
  }

  @override
  String lookForwardSuggestion(String gender) {
    String _temp0 = intl.Intl.selectLogic(
      gender,
      {
        'male': 'ابتسم وتطلع إلى الأمام',
        'female': 'ابتسمي وتطلعي إلى الأمام',
        'other': 'ابتسم/ي وتطلع/ي إلى الأمام',
      },
    );
    return '$_temp0';
  }

  @override
  String get notificationCustomMessageLabel =>
      'اكتب رسالة التذكير هنا (اختياري):';

  @override
  String get notificationCustomMessageHint => 'أدخل رسالة التذكير...';

  @override
  String get speechDictationAction => 'إملاء النص';

  @override
  String get speechDictationDisclosureTitle =>
      'هل تريد استخدام الإملاء الصوتي؟';

  @override
  String get speechDictationDisclosureMessage =>
      'قد يرسل جهازك أو متصفحك الكلام إلى خدمة للتعرّف على الكلام من أجل معالجته. لا يخزن هذا التطبيق الصوت ولا يرسل النص المملى إلى التحليلات. قد تنطبق سياسات موفري خدمة التعرّف. يمكنك مراجعة النص وتعديله قبل الحفظ.';

  @override
  String get speechDictationDisclosureAccept => 'متابعة';

  @override
  String get speechDictationDisclosureDecline => 'ليس الآن';

  @override
  String get speechDictationLanguagePickerTitle => 'اختر لغة الإملاء';

  @override
  String get speechDictationListeningLabel => 'جارٍ الاستماع…';

  @override
  String get speechDictationStopAndApplyAction => 'إيقاف وتطبيق';

  @override
  String get speechDictationDiscardAction => 'تجاهل';

  @override
  String get speechDictationUnavailable =>
      'الإملاء الصوتي غير متاح على هذا الجهاز.';

  @override
  String get speechDictationError =>
      'تعذر إكمال الإملاء الصوتي. يرجى المحاولة مرة أخرى.';

  @override
  String get speechDictationTooLong => 'النص المملى طويل جدًا لهذا الحقل.';

  @override
  String get speechDictationPhoneInvalid =>
      'رقم الهاتف المملى غير صالح للبلد المحدد.';

  @override
  String get notificationsPermissionDeniedTitle => 'الإشعارات محظورة';

  @override
  String get notificationsPermissionDeniedBody =>
      'لتلقي التذكيرات، يرجى السماح بالإشعارات في إعدادات جهازك';

  @override
  String get notificationsOpenSettings => 'فتح الإعدادات';

  @override
  String get notificationsEnable => 'تفعيل الإشعارات';

  @override
  String get notificationsSetTime => 'تعيين الوقت';

  @override
  String get notificationsDebugPanelEnabled => 'تم تفعيل لوحة تصحيح التذكيرات';

  @override
  String get notificationsDebugPanelHidden => 'تم إخفاء لوحة تصحيح التذكيرات';

  @override
  String get resetReminderCancellationFailed =>
      'تعذر إلغاء التذكير. لم تتم إعادة ضبط بياناتك.';

  @override
  String get resetDataFailed =>
      'تعذرت إعادة ضبط بياناتك. يرجى المحاولة مرة أخرى.';

  @override
  String get authLoginTab => 'تسجيل الدخول';

  @override
  String get authSignupTab => 'إنشاء حساب';

  @override
  String get authSkip => 'المتابعة بدون حساب';

  @override
  String get authEmailHint => 'عنوان البريد الإلكتروني';

  @override
  String get authPasswordHint => 'كلمة مرورك';

  @override
  String get authConfirmPasswordHint => 'تأكيد كلمة المرور';

  @override
  String get authNameHint => 'الاسم الكامل';

  @override
  String get authLoginButton => 'تسجيل الدخول';

  @override
  String get authSignupButton => 'إنشاء حساب';

  @override
  String get authForgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get authGoogleButton => 'المتابعة مع Google';

  @override
  String get authAppleButton => 'المتابعة مع Apple';

  @override
  String get authEmailSignIn => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get authLandingIntro =>
      'خطتك الشخصية للحظات الصعبة، دائمًا في متناول اليد.';

  @override
  String get authGuestNote =>
      'بدون حساب، يُحفظ كل شيء على هذا الجهاز فقط. يمكن ربط حساب لاحقًا للنسخ الاحتياطي والمزامنة.';

  @override
  String get authEmailFieldLabel => 'بريدك الإلكتروني';

  @override
  String get authFieldRequired => 'حقل مطلوب';

  @override
  String get authErrorInvalidEmail => 'عنوان البريد الإلكتروني غير صالح';

  @override
  String get authErrorWeakPassword =>
      'يجب أن تحتوي كلمة المرور على 6 أحرف على الأقل';

  @override
  String get authErrorPasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get authErrorUserNotFound =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get authErrorEmailInUse => 'يوجد حساب بالفعل بهذا البريد الإلكتروني';

  @override
  String get authErrorGeneric => 'حدث خطأ. يرجى المحاولة مرة أخرى.';

  @override
  String get authErrorGoogleInterrupted =>
      'تمت مقاطعة تسجيل الدخول. يُرجى المحاولة مرة أخرى.';

  @override
  String get authErrorGoogleUiUnavailable =>
      'تعذّر فتح تسجيل الدخول. يُرجى العودة إلى هذه الشاشة والمحاولة مرة أخرى.';

  @override
  String get authErrorGoogleRestart =>
      'تعذّر بدء تسجيل الدخول باستخدام Google. أغلق التطبيق وافتحه مجددًا قبل المحاولة مرة أخرى. إذا استمرت المشكلة، تواصل مع الدعم.';

  @override
  String get authErrorGoogleCleanupPending =>
      'لا يزال تسجيل الخروج من Google قيد الإكمال. حاول مجددًا بعد قليل. إذا ظل تسجيل الدخول غير متاح، أغلق التطبيق وافتحه مجددًا.';

  @override
  String get authForgotPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get authForgotPasswordHint => 'أدخل عنوان بريدك الإلكتروني';

  @override
  String get authForgotPasswordButton => 'إرسال رابط إعادة التعيين';

  @override
  String get authForgotPasswordSuccess =>
      'تحقق من بريدك الإلكتروني للحصول على رابط إعادة التعيين';

  @override
  String get authSignOut => 'تسجيل الخروج';

  @override
  String get accountDetails => 'تفاصيل الحساب';

  @override
  String get deletionReceiptTitle => 'حالة حذف الحساب';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deletionSave => 'احفظ نسخة أولًا';

  @override
  String get deletionWarning =>
      'يؤدي حذف الحساب إلى إزالة ملفك الشخصي وتذكيراتك. وستُحذف أيضًا خطتك الشخصية ويومياتك وصورك وبقية بيانات التطبيق على هذا الجهاز، بما فيها ما حفظته سابقًا كضيف.';

  @override
  String get deletionCopies =>
      'يمكنك الرجوع الآن لحفظ ما تحتاج إليه. ستبقى النسخ المحفوظة خارج التطبيق في مكانها. قد تحتاج الأجهزة الأخرى إلى الاتصال بالإنترنت مجددًا.';

  @override
  String get deletionTiming =>
      'يبدأ الحذف فور قبول الخادم لطلبك ولا يمكن التراجع عنه. قد تستغرق المحاولات الإضافية وقتًا أطول. نحتفظ بسجل للطلب لمدة 30 يومًا بعد اكتمال الحذف لعرض حالته ومنع تكراره.';

  @override
  String get deletionVerify => 'التحقق من الهوية';

  @override
  String get deletionVerifyHint =>
      'تحقّق أولًا من ملكيتك لهذا الحساب. ستؤكد الحذف في الخطوة التالية.';

  @override
  String get deletionVerifyFailed =>
      'تعذّر التحقق من هذا الحساب. تأكّد من اتصالك بالإنترنت وحاول مجددًا باستخدام الحساب نفسه.';

  @override
  String get deletionAppleRecovery =>
      'هذا الحساب مرتبط بـ Apple. لحذفه، استخدم جهاز iPhone يدعم تسجيل الدخول باستخدام Apple أو تواصل مع الدعم. سيتحقق فريق الدعم من ملكية الحساب ويطلب منك تأكيد الحذف. لا تشارك كلمات المرور أو الرموز.';

  @override
  String get deletionUnavailable =>
      'لا يمكننا التحقق من هذا الحساب هنا. سجّل الدخول مجددًا على جهاز يدعم طريقة تسجيل دخولك.';

  @override
  String get deletionConfirm => 'هل تريد حذف هذا الحساب نهائيًا؟';

  @override
  String get deletionConfirmAction => 'حذف نهائي';

  @override
  String get deletionBack => 'رجوع';

  @override
  String get deletionRejected =>
      'لم يُقبل الطلب. تحقّق من حسابك مجددًا لإعادة المحاولة.';

  @override
  String get deletionContactSupport => 'التواصل مع الدعم';

  @override
  String get deletionCheckStatus => 'إعادة محاولة حذف الحساب';

  @override
  String get deletionPending => 'تم قبول طلبك. جارٍ حذف الحساب.';

  @override
  String get deletionComplete => 'تم حذف حسابك.';

  @override
  String get deletionUnknown =>
      'قد يكون حذف الحساب قد بدأ بالفعل. حاول مجددًا أو تواصل مع الدعم إذا تعذر تسجيل الدخول.';

  @override
  String get deletionCleanupFailed =>
      'تم قبول طلبك. حاول مجددًا لإكمال إزالة البيانات من هذا الجهاز.';

  @override
  String get deletionDone => 'تم';

  @override
  String get authSignOutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get authSignOutConfirmBody =>
      'ستحتاج إلى تسجيل الدخول مرة أخرى للوصول إلى جميع الميزات.';

  @override
  String get authNotSignedInTitle => 'سجّل دخولك لتفعيل الإشعارات';

  @override
  String get authNotSignedInBody =>
      'أنشئ حساباً أو سجّل دخولك لإعداد تذكيرات يومية.';

  @override
  String get authNotSignedInButton => 'تسجيل الدخول';

  @override
  String get moodMedicineTitle => 'متابعة المزاج والطب الشخصي';

  @override
  String get moodMedicineSubtitle => 'لاحظ أنماط مزاجك وأنشطتك اليومية.';

  @override
  String get moodMedicineQuickCheckIn => 'تسجيل سريع';

  @override
  String get moodMedicineCheckIn => 'تسجيل';

  @override
  String get moodMedicineHowFeel => 'كيف تشعر الآن؟';

  @override
  String get moodMedicineChooseMood => 'اختر مزاجًا واحدًا';

  @override
  String get moodMedicineMoodVeryLow => 'منخفض جدًا';

  @override
  String get moodMedicineMoodLow => 'منخفض';

  @override
  String get moodMedicineMoodOkay => 'مقبول';

  @override
  String get moodMedicineMoodGood => 'جيد';

  @override
  String get moodMedicineMoodVeryGood => 'جيد جدًا';

  @override
  String get moodMedicineEmotions => 'المشاعر';

  @override
  String get moodMedicineEmotionsHint => 'اختر كل المشاعر التي تناسبك.';

  @override
  String get moodMedicineEmotionCalm => 'هادئ';

  @override
  String get moodMedicineEmotionSad => 'حزين';

  @override
  String get moodMedicineEmotionAnxious => 'قلق';

  @override
  String get moodMedicineEmotionIrritated => 'منزعج';

  @override
  String get moodMedicineEmotionTired => 'متعب';

  @override
  String get moodMedicineEmotionGrateful => 'ممتن';

  @override
  String get moodMedicineEmotionHopeful => 'متفائل';

  @override
  String get moodMedicineEmotionOverwhelmed => 'مثقل';

  @override
  String get moodMedicineEmotionLonely => 'وحيد';

  @override
  String get moodMedicineEmotionEnergized => 'مفعم بالطاقة';

  @override
  String get moodMedicineManageEmotions => 'إدارة المشاعر';

  @override
  String get moodMedicineEmotionsInList => 'في قائمتي';

  @override
  String get moodMedicineMoreEmotions => 'المزيد من المشاعر';

  @override
  String get moodMedicineCustomEmotions => 'مشاعري';

  @override
  String get moodMedicineAdd => 'إضافة';

  @override
  String get moodMedicineAddCustomEmotion => 'إضافة شعور شخصي';

  @override
  String get moodMedicineEditCustomEmotion => 'تعديل شعور شخصي';

  @override
  String get moodMedicineEmotionName => 'اسم الشعور';

  @override
  String get moodMedicineEmotionNameRequired => 'أدخل اسمًا للشعور.';

  @override
  String get moodMedicineEmotionDuplicate =>
      'هذا الشعور موجود بالفعل. إن لم يظهر في قائمتك، فابحث عنه ضمن \"المزيد من المشاعر\".';

  @override
  String get moodMedicineDeleteEmotionTitle => 'حذف هذا الشعور؟';

  @override
  String get moodMedicineDeleteEmotionBody =>
      'لن يظهر في التسجيلات المستقبلية. ستحتفظ التسجيلات السابقة باسمه المحفوظ.';

  @override
  String get moodMedicineDeleteEmotionConfirm => 'حذف الشعور';

  @override
  String get moodMedicineEmotionsEmpty =>
      'لا توجد مشاعر في قائمتك. يمكنك إضافتها من \"إدارة المشاعر\".';

  @override
  String get moodMedicineActivityIcon => 'الرمز';

  @override
  String get moodMedicineActivityIconDefault => 'قلب (افتراضي)';

  @override
  String get moodMedicineActivityColor => 'اللون';

  @override
  String get moodMedicineColorGrey => 'رمادي';

  @override
  String get moodMedicineColorPurple => 'بنفسجي';

  @override
  String get moodMedicineColorBlue => 'أزرق';

  @override
  String get moodMedicineColorGreen => 'أخضر';

  @override
  String get moodMedicineColorOrange => 'برتقالي';

  @override
  String get moodMedicineColorRed => 'أحمر';

  @override
  String get moodMedicineEmotionJoyful => 'مبتهج';

  @override
  String get moodMedicineEmotionContent => 'راضٍ';

  @override
  String get moodMedicineEmotionProud => 'فخور';

  @override
  String get moodMedicineEmotionLoved => 'محبوب';

  @override
  String get moodMedicineEmotionConnected => 'مرتبط بالآخرين';

  @override
  String get moodMedicineEmotionExcited => 'متحمس';

  @override
  String get moodMedicineEmotionMotivated => 'متحفز';

  @override
  String get moodMedicineEmotionRelieved => 'ارتياح';

  @override
  String get moodMedicineEmotionPeaceful => 'سكينة';

  @override
  String get moodMedicineEmotionCurious => 'فضولي';

  @override
  String get moodMedicineEmotionInspired => 'ملهم';

  @override
  String get moodMedicineEmotionConfident => 'واثق بنفسي';

  @override
  String get moodMedicineEmotionAngry => 'غاضب';

  @override
  String get moodMedicineEmotionFrustrated => 'محبط';

  @override
  String get moodMedicineEmotionStressed => 'متوتر';

  @override
  String get moodMedicineEmotionDisappointed => 'خائب الأمل';

  @override
  String get moodMedicineEmotionHurt => 'مجروح';

  @override
  String get moodMedicineEmotionInsecure => 'غير واثق';

  @override
  String get moodMedicineEmotionConfused => 'مشوّش';

  @override
  String get moodMedicineEmotionFearful => 'خوف';

  @override
  String get moodMedicineEmotionBored => 'ملول';

  @override
  String get moodMedicineEmotionEmpty => 'فراغ';

  @override
  String get moodMedicineEmotionRestless => 'مضطرب';

  @override
  String get moodMedicineEmotionGuilt => 'شعور بالذنب';

  @override
  String get moodMedicineOptionalNote => 'ملاحظة اختيارية';

  @override
  String get moodMedicineNoteHint => 'ما الذي تريد تذكّره؟';

  @override
  String get moodMedicineNotePrivacy =>
      'تبقى الملاحظات على هذا الجهاز ولا تُدرج في التقارير إلا إذا اخترت تضمينها.';

  @override
  String get moodMedicineContinue => 'متابعة';

  @override
  String get moodMedicineBack => 'رجوع';

  @override
  String get moodMedicineSave => 'حفظ التسجيل';

  @override
  String get moodMedicineSaving => 'جارٍ الحفظ…';

  @override
  String get moodMedicineCancel => 'إلغاء';

  @override
  String get moodMedicineClose => 'إغلاق';

  @override
  String get moodMedicineCheckInSaved => 'تم حفظ التسجيل.';

  @override
  String get moodMedicineCheckInPrompt => 'تسجيل سريع لليوم';

  @override
  String get moodMedicineCheckInPromptBody =>
      'لم تحفظ تسجيلًا للمزاج اليوم بعد. تكفي دقيقة واحدة.';

  @override
  String get moodMedicineActivities => 'الأنشطة';

  @override
  String get moodMedicineActivitiesHint => 'اختر أي شيء كان جزءًا من يومك.';

  @override
  String get moodMedicineManageActivities => 'إدارة الأنشطة';

  @override
  String get moodMedicineDefaultActivities => 'أنشطة مقترحة';

  @override
  String get moodMedicineHiddenActivities => 'أنشطة مخفية';

  @override
  String get moodMedicineCustomActivities => 'أنشطتي';

  @override
  String get moodMedicineNoCustomActivities => 'لا توجد أنشطة شخصية بعد.';

  @override
  String get moodMedicineNoActivitiesSelected => 'لم يتم اختيار أنشطة';

  @override
  String get moodMedicineHide => 'إخفاء';

  @override
  String get moodMedicineRestore => 'استعادة';

  @override
  String get moodMedicineEdit => 'تعديل';

  @override
  String get moodMedicineDelete => 'حذف';

  @override
  String get moodMedicineAddCustomActivity => 'إضافة نشاط شخصي';

  @override
  String get moodMedicineEditCustomActivity => 'تعديل نشاط شخصي';

  @override
  String get moodMedicineActivityName => 'اسم النشاط';

  @override
  String get moodMedicineActivityNameHint => 'مثال: البستنة';

  @override
  String get moodMedicineActivityNameRequired => 'أدخل اسمًا للنشاط.';

  @override
  String get moodMedicineSaveActivity => 'حفظ النشاط';

  @override
  String get moodMedicineDeleteActivityTitle => 'حذف هذا النشاط؟';

  @override
  String get moodMedicineDeleteActivityBody =>
      'لن يظهر في التسجيلات المستقبلية. ستحتفظ التسجيلات السابقة باسمه المحفوظ.';

  @override
  String get moodMedicineDeleteActivityConfirm => 'حذف النشاط';

  @override
  String get moodMedicineActivityHistoryNote =>
      'لا يغيّر تعديل النشاط أو حذفه تسجيلاتك السابقة.';

  @override
  String get moodMedicineActivityPhysicalActivity => 'الحركة';

  @override
  String get moodMedicineActivityPhysicalActivityDescription =>
      'سجّل مشيًا أو تمارين تمدد أو رياضة أو تنقلاً نشطًا أو أي حركة تستمتع بها.';

  @override
  String get moodMedicineActivityPhysicalActivityGuidance =>
      'تشمل إرشادات منظمة الصحة العالمية للبالغين 150–300 دقيقة من النشاط المعتدل أو 75–150 دقيقة من النشاط القوي أسبوعيًا. أي قدر من الحركة أفضل من عدمها.';

  @override
  String get moodMedicineActivityRestorativeSleep => 'النوم';

  @override
  String get moodMedicineActivityRestorativeSleepDescription =>
      'لاحظ روتين نوم أو راحة أو ليلة نوم شعرت بأنها متجددة.';

  @override
  String get moodMedicineActivityRestorativeSleepGuidance =>
      'تقول مراكز مكافحة الأمراض والوقاية منها إن البالغين بعمر 18–60 يحتاجون عمومًا إلى 7 ساعات أو أكثر من النوم كل ليلة؛ وتختلف الاحتياجات مع العمر.';

  @override
  String get moodMedicineActivityNourishingMeal => 'وجبة مغذية';

  @override
  String get moodMedicineActivityNourishingMealDescription =>
      'لاحظ وجبة منتظمة أو ترطيبًا أو اختيارًا غذائيًا آخر دعم يومك.';

  @override
  String get moodMedicineActivityNourishingMealGuidance =>
      'يضم المعهد الوطني للصحة النفسية الوجبات الصحية المنتظمة والترطيب ضمن أفكار الرعاية الذاتية اليومية.';

  @override
  String get moodMedicineActivitySocialConnection => 'التواصل الاجتماعي';

  @override
  String get moodMedicineActivitySocialConnectionDescription =>
      'سجّل رسالة أو مكالمة أو نشاطًا مشتركًا أو تواصلاً ذا معنى.';

  @override
  String get moodMedicineActivitySocialConnectionGuidance =>
      'تقترح مراكز مكافحة الأمراض والوقاية منها أفعالًا صغيرة للتواصل وتذكر أنه لا توجد جرعة أو إرشادات رسمية للتواصل الاجتماعي.';

  @override
  String get moodMedicineActivityDaylightNature => 'ضوء النهار والطبيعة';

  @override
  String get moodMedicineActivityDaylightNatureDescription =>
      'لاحظ وقتًا في الخارج أو ضوء النهار أو لحظة في الطبيعة كانت مهمة لك.';

  @override
  String get moodMedicineActivityDaylightNatureGuidance =>
      'يذكر المعهد الوطني للصحة النفسية قضاء الوقت في الطبيعة ضمن أنشطة يستمتع بها بعض الناس كجزء من الرعاية الذاتية.';

  @override
  String get moodMedicineActivityMusic => 'الموسيقى';

  @override
  String get moodMedicineActivityMusicDescription =>
      'سجّل الاستماع إلى الموسيقى أو عزفها أو صنعها إذا كانت جزءًا من يومك.';

  @override
  String get moodMedicineActivityMusicGuidance =>
      'يذكر المعهد الوطني للصحة النفسية الاستماع إلى الموسيقى ضمن أنشطة يستمتع بها بعض الناس كجزء من الرعاية الذاتية.';

  @override
  String get moodMedicineActivityLaughter => 'الضحك';

  @override
  String get moodMedicineActivityLaughterDescription =>
      'سجّل لحظة ضحك أو خفة كانت ذات معنى لك.';

  @override
  String get moodMedicineActivityLaughterGuidance =>
      'هذه ملاحظة شخصية وليست علاجًا أو وعدًا بكيف ينبغي أن تشعر.';

  @override
  String get moodMedicineActivityActsOfKindness => 'أعمال اللطف';

  @override
  String get moodMedicineActivityActsOfKindnessDescription =>
      'سجّل فعلًا صغيرًا من الاهتمام أو العطاء أو المساعدة كان مهمًا لك.';

  @override
  String get moodMedicineActivityActsOfKindnessGuidance =>
      'يمكن أن يشمل التواصل أفعالًا صغيرة من العطاء والتلقي؛ اختر ما يناسبك.';

  @override
  String get moodMedicineSource => 'المصدر';

  @override
  String get moodMedicineOpenSource => 'فتح المصدر';

  @override
  String get moodMedicineSourceWhoPhysicalActivity =>
      'منظمة الصحة العالمية: النشاط البدني';

  @override
  String get moodMedicineSourceCdcSleep =>
      'مراكز مكافحة الأمراض والوقاية منها: عن النوم';

  @override
  String get moodMedicineSourceNimhSelfCare =>
      'المعهد الوطني للصحة النفسية: العناية بصحتك النفسية';

  @override
  String get moodMedicineSourceCdcConnection =>
      'مراكز مكافحة الأمراض والوقاية منها: تحسين التواصل الاجتماعي';

  @override
  String get moodMedicineEducation => 'الطب الشخصي';

  @override
  String get moodMedicineEducationDoseTitle => 'D.O.S.E. في سياقه';

  @override
  String get moodMedicineEducationDoseIntro =>
      'D.O.S.E. اختصار شائع في سياق العافية للدوبامين والأوكسيتوسين والسيروتونين والإندورفينات. يمكن أن يكون تذكيرًا بملاحظة ما يدعمك، وليس قاعدة لما ينبغي أن يفعله جسمك.';

  @override
  String get moodMedicineEducationDisclaimer =>
      'هذا المحتوى ليس نصيحة طبية أو تشخيصًا أو علاجًا. لا تطلق الأنشطة مادة كيميائية محددة في الدماغ بصورة موثوقة أو حتمية. تحدّث مع مختص مؤهل عند وجود مخاوف صحية.';

  @override
  String get moodMedicineDoseDopamine => 'الدوبامين';

  @override
  String get moodMedicineDoseDopamineDescription =>
      'ناقل عصبي يشارك في وظائف دماغية متعددة، منها المكافأة والحركة والدافعية.';

  @override
  String get moodMedicineDoseOxytocin => 'الأوكسيتوسين';

  @override
  String get moodMedicineDoseOxytocinDescription =>
      'هرمون وناقل عصبي يشارك في الترابط الاجتماعي ووظائف جسدية أخرى.';

  @override
  String get moodMedicineDoseSerotonin => 'السيروتونين';

  @override
  String get moodMedicineDoseSerotoninDescription =>
      'ناقل عصبي يشارك في وظائف جسدية كثيرة، منها المزاج والنوم والهضم.';

  @override
  String get moodMedicineDoseEndorphins => 'الإندورفينات';

  @override
  String get moodMedicineDoseEndorphinsDescription =>
      'ببتيدات أفيونية طبيعية تشارك في استجابات الألم والضغط.';

  @override
  String get moodMedicineVideoTitle => 'فيديو الطب الشخصي';

  @override
  String get moodMedicineVideoPlaceholder =>
      'سيتوفر هنا قريبًا فيديو تعليمي قصير.';

  @override
  String get moodMedicineInsights => 'الرؤى';

  @override
  String get moodMedicineViewInsights => 'عرض الرؤى';

  @override
  String get moodMedicineToday => 'اليوم';

  @override
  String get moodMedicineWeek => 'أسبوع';

  @override
  String get moodMedicineMonth => 'شهر';

  @override
  String get moodMedicineYear => 'سنة';

  @override
  String get moodMedicineTrend => 'اتجاه المزاج';

  @override
  String moodMedicineTrendSummary(String range, String summary) {
    return 'اتجاه المزاج للفترة $range: $summary';
  }

  @override
  String get moodMedicineActivitiesOverlay => 'الأنشطة في هذه التسجيلات';

  @override
  String get moodMedicineEachCheckIn => 'المزاج في كل تسجيل';

  @override
  String get moodMedicineNoEntries => 'لا توجد تسجيلات في هذا النطاق بعد.';

  @override
  String moodMedicineTrendOmitted(int limit, int omitted) {
    String _temp0 = intl.Intl.pluralLogic(
      omitted,
      locale: localeName,
      other: 'لا يتم عرض $omitted تسجيل أقدم.',
      many: 'لا يتم عرض $omitted تسجيلاً أقدم.',
      few: 'لا يتم عرض $omitted تسجيلات أقدم.',
      two: 'لا يتم عرض تسجيلين أقدمين.',
      one: 'لا يتم عرض تسجيل أقدم واحد.',
      zero: 'لا توجد تسجيلات أقدم غير معروضة.',
    );
    return 'يتم عرض أحدث $limit تسجيل؛ $_temp0';
  }

  @override
  String get moodMedicineOneEntry =>
      'تم حفظ تسجيل واحد. ستجعل التسجيلات الإضافية الاتجاه أوضح.';

  @override
  String get moodMedicineAssociation => 'ارتباط النشاط';

  @override
  String get moodMedicineAssociationExplanation =>
      'تقارن هذه الميزة متوسطات المزاج اليومية في الأيام التي تضم النشاط والأيام التي لا تضمه. إنها تعرض ارتباطًا لا سببًا.';

  @override
  String get moodMedicineAssociationUnavailable =>
      'يلزم ثلاثة أيام مسجلة على الأقل مع النشاط وثلاثة أيام بدونه لإظهار ارتباط.';

  @override
  String moodMedicineAssociationSummary(
    String activity,
    String withMood,
    String withoutMood,
  ) {
    return 'في الأيام التي سُجل فيها $activity، كان المتوسط اليومي $withMood؛ وفي الأيام المسجلة الأخرى كان $withoutMood.';
  }

  @override
  String get moodMedicineWithActivity => 'أيام مع النشاط';

  @override
  String get moodMedicineWithoutActivity => 'أيام بدون النشاط';

  @override
  String get moodMedicineAssociationNotCausation => 'الارتباط لا يعني السببية.';

  @override
  String get moodMedicineExport => 'تصدير التقرير';

  @override
  String get moodMedicineExportReportTitle => 'تقرير متابعة المزاج';

  @override
  String get moodMedicineExportRange => 'النطاق الزمني';

  @override
  String get moodMedicineExportPdf => 'PDF';

  @override
  String get moodMedicineExportPng => 'صورة (PNG)';

  @override
  String get moodMedicineShare => 'مشاركة';

  @override
  String get moodMedicineDownload => 'تنزيل';

  @override
  String get moodMedicinePreparingExport => 'جارٍ إعداد التقرير…';

  @override
  String get moodMedicineIncludeNotes => 'تضمين الملاحظات الشخصية';

  @override
  String get moodMedicineNotesPrivacy =>
      'يكون هذا الخيار متوقفًا افتراضيًا. قد تحتوي الملاحظات على معلومات حساسة ولا تُدرج إلا عند تشغيله صراحةً.';

  @override
  String get moodMedicineNotesExcluded => 'لا تُدرج الملاحظات الشخصية.';

  @override
  String get moodMedicineExportSources => 'المصادر التعليمية';

  @override
  String get moodMedicineExportError =>
      'تعذر إعداد التقرير. يرجى المحاولة مرة أخرى.';

  @override
  String get moodMedicineRetry => 'إعادة المحاولة';

  @override
  String get moodMedicineSaveFailed =>
      'لم يتم حفظ التسجيل. ما زالت مسودتك هنا.';

  @override
  String get moodMedicineLoading => 'جارٍ تحميل متتبع المزاج…';

  @override
  String get moodMedicineNotMedicalAdvice =>
      'تدعم هذه الأداة التأمل الذاتي وليست نصيحة طبية أو تشخيصًا أو علاجًا.';

  @override
  String get moodMedicineReportNoNotes => 'لا توجد ملاحظات شخصية مضمنة';

  @override
  String get moodMedicineView => 'عرض';

  @override
  String get moodMedicinePreviewPdf => 'معاينة PDF';

  @override
  String get moodMedicinePreviewPng => 'معاينة الصورة';

  @override
  String get moodMedicinePreviewError =>
      'تعذر فتح معاينة التقرير. يرجى المحاولة مرة أخرى.';

  @override
  String get moodMedicinePngPrintGuidance =>
      'لطباعة موثوقة للتقارير الطويلة، اختر PDF.';

  @override
  String get moodMedicinePngTooLarge =>
      'تقرير PNG هذا كبير جدًا. اختر PDF للحصول على تقرير موثوق.';

  @override
  String get moodMedicineRecoveryTitle => 'يحتاج سجل المزاج إلى اهتمام';

  @override
  String get moodMedicineRecoveryBody =>
      'تعذر قراءة سجل الطب الشخصي المحفوظ. أعد المحاولة للاحتفاظ به، أو تخلّص من هذا السجل غير القابل للقراءة فقط وابدأ بسجل فارغ جديد.';

  @override
  String get moodMedicineDiscardUnreadable =>
      'التخلص من السجل غير القابل للقراءة';

  @override
  String get moodMedicineDiscardUnreadableTitle =>
      'التخلص من سجل المزاج غير القابل للقراءة؟';

  @override
  String get moodMedicineDiscardUnreadableBody =>
      'يستبدل هذا الإجراء سجل الطب الشخصي فقط على هذا الجهاز بسجل فارغ. لا يمكن التراجع عنه.';

  @override
  String get breathingTitle => 'تذكّر أن تتنفّس';

  @override
  String get breathingIntro => 'خذوا لحظة لأنفسكم مع ثماني دورات تنفّس هادئة.';

  @override
  String get breathingGuidance =>
      'في المرّات الأولى، يُنصح بالتدرّب أثناء الاستلقاء أو الجلوس براحة. ضعوا يدًا برفق على البطن وأخرى على الصدر، ولاحظوا كيف ترتفع اليد على البطن مع الشهيق وتنخفض مع الزفير.';

  @override
  String get breathingCredits =>
      'استُوحي تمرين «تذكّر أن تتنفّس» من تطبيق Breathe2Relax التابع لـ T2 / وزارة الدفاع الأمريكية. يستند التمرين إلى بروتوكولات بحثية لتنظيم استجابات الجسم، إلى جانب رؤى وإرشادات خبراء من واقع التجربة في مجال الصحة النفسية والتأهيل، لتعزيز المرونة النفسية في تطبيق Living Positively.';

  @override
  String get breathingInfo => 'حول التمرين';

  @override
  String get breathingExplanation =>
      'في التنفّس السطحي يتحرّك الجزء العلوي من الصدر غالبًا. في التنفّس الحجابي، تنفّسوا برفق عبر الأنف ودعوا البطن يرتفع مع الشهيق ويهبط مع الزفير. اختاروا إيقاعًا مريحًا. يمكنكم التوقّف مؤقّتًا أو إنهاء التمرين متى شئتم.';

  @override
  String get breathingQuickStart => 'بدء سريع';

  @override
  String get breathingCustomize => 'تخصيص';

  @override
  String get breathingHistory => 'سجلّ التمارين';

  @override
  String get breathingBasic => 'تمرين أساسي';

  @override
  String get breathingBox => 'التنفّس المربّع';

  @override
  String get breathingCustom => 'تمرين مخصّص';

  @override
  String get breathingStart => 'بدء التمرين المختار';

  @override
  String get breathingSkip => 'تخطّي';

  @override
  String get breathingNext => 'التالي';

  @override
  String get breathingSave => 'حفظ الإعدادات';

  @override
  String get breathingBack => 'رجوع';

  @override
  String breathingStep(int step) {
    return 'الخطوة $step من 3';
  }

  @override
  String get breathingBackground => 'اختيار خلفية';

  @override
  String get breathingForest => 'غابة';

  @override
  String get breathingMountains => 'جبال';

  @override
  String get breathingCosmos => 'فضاء';

  @override
  String get breathingBeach => 'شاطئ';

  @override
  String get breathingFlowers => 'زهور';

  @override
  String get breathingSunset => 'غروب';

  @override
  String get breathingHouse => 'منزل بسيط';

  @override
  String get breathingMonastery => 'دير';

  @override
  String get breathingPersonal => 'صورتي';

  @override
  String get breathingChoosePhoto => 'اختيار صورة شخصية';

  @override
  String get breathingPhotoLocal =>
      'تُحفظ نسخة مصغّرة من صورة واحدة على هذا الجهاز فقط، ولا تُرفع إلى أي خادم.';

  @override
  String get breathingInhaleDuration => 'مدّة الشهيق';

  @override
  String get breathingExhaleDuration => 'مدّة الزفير';

  @override
  String get breathingInhale => 'شهيق';

  @override
  String get breathingExhale => 'زفير';

  @override
  String get breathingHold => 'احبسوا النفس';

  @override
  String get breathingMeasure => 'اضغطوا باستمرار للقياس';

  @override
  String get breathingMeasureHint =>
      'اتركوا الزر عند انتهاء النفس. اختاروا بين 3 و9 ثوانٍ، أو استخدموا زرّي الناقص والزائد.';

  @override
  String breathingSeconds(num seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String secondsString = secondsNumberFormat.format(seconds);

    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$secondsString ثانية',
      many: '$secondsString ثانية',
      few: '$secondsString ثوانٍ',
      two: '$secondsString ثانيتان',
      one: '$secondsString ثانية',
      zero: '$secondsString ثانية',
    );
    return '$_temp0';
  }

  @override
  String get breathingDecrease => 'تقليل المدّة ثانية واحدة';

  @override
  String get breathingIncrease => 'زيادة المدّة ثانية واحدة';

  @override
  String get breathingPreMessage =>
      'لنطمئن على شعوركم الآن. هذا التمرين دعوة للاسترخاء وإبطاء الإيقاع.';

  @override
  String get breathingStressQuestion =>
      'ما مستوى التوتّر الذي تشعرون به؟ (1–10)';

  @override
  String get breathingNoRating => 'لم يُسجّل';

  @override
  String get breathingBefore => 'قبل';

  @override
  String get breathingAfter => 'بعد';

  @override
  String get breathingCompleteMessage =>
      'أحسنتم. منحتم جسمكم ونفسكم لحظة من الهدوء والاسترخاء وإبطاء الإيقاع. كلّ تمرين كهذا يقوّيكم.';

  @override
  String get breathingStoppedMessage =>
      'كلّ نفس واعٍ أخذتموه هو مكسب لكم. من الجيّد أنكم أصغيتم إلى جسمكم وتوقّفتم عندما شعرتم أنّ ذلك مناسب. يمكنكم العودة إلى التمرين متى شئتم.';

  @override
  String get breathingPause => 'توقّف مؤقّت';

  @override
  String get breathingPaused => 'التمرين متوقّف مؤقّتًا';

  @override
  String get breathingContinue => 'متابعة';

  @override
  String get breathingRestart => 'البدء من جديد';

  @override
  String get breathingEnd => 'إنهاء التمرين';

  @override
  String get breathingDone => 'تمّ';

  @override
  String get breathingShowCircle => 'إظهار دائرة التنفّس';

  @override
  String get breathingHideCircle => 'إخفاء دائرة التنفّس';

  @override
  String get breathingShowText => 'إظهار نصّ الإرشادات';

  @override
  String get breathingHideText => 'إخفاء نصّ الإرشادات';

  @override
  String get breathingShowControls => 'إظهار أدوات التحكّم';

  @override
  String get breathingHideControls => 'إخفاء أدوات التحكّم';

  @override
  String breathingCycle(int cycle) {
    return 'الدورة $cycle من 8';
  }

  @override
  String breathingCompletedCycles(int cycles) {
    return 'الدورات المكتملة: $cycles من 8';
  }

  @override
  String get breathingLoading => 'جارٍ تحميل التمرين…';

  @override
  String get breathingRetry => 'إعادة المحاولة';

  @override
  String get breathingSaveFailed =>
      'لم تُحفظ التغييرات. يمكنكم إعادة المحاولة قبل المغادرة.';

  @override
  String get breathingError =>
      'تعذّر إكمال الإجراء. ما زال اختياركم السابق محفوظًا.';

  @override
  String get breathingRecoveryTitle => 'يحتاج سجلّ التمارين إلى الانتباه';

  @override
  String get breathingRecoveryBody =>
      'تعذّرت قراءة بيانات التمرين المحفوظة. أعيدوا المحاولة للاحتفاظ بها، أو اختاروا حذف بيانات التنفّس غير القابلة للقراءة فقط.';

  @override
  String get breathingDiscard => 'حذف بيانات التنفّس غير القابلة للقراءة';

  @override
  String get breathingDiscardConfirm =>
      'سيؤدّي هذا إلى حذف إعدادات التنفّس والصورة والسجلّ غير القابلة للقراءة على هذا الجهاز. لا يمكن التراجع عن ذلك.';

  @override
  String get breathingCancel => 'إلغاء';

  @override
  String get breathingLeaveWithoutSaving => 'المغادرة دون حفظ';

  @override
  String get breathingHistoryEmpty => 'ستظهر تمارينكم هنا.';

  @override
  String get breathingCompleted => 'مكتمل';

  @override
  String get breathingStopped => 'انتهى مبكّرًا';

  @override
  String get reminderTitleFirst => 'ذكّر';

  @override
  String get reminderTitleSecond => 'ني';

  @override
  String get reminderPageSubtitle => 'اختر تذكيرات تناسب يومك';

  @override
  String get reminderAppSection => 'تذكير من التطبيق';

  @override
  String get reminderAppTitle => 'كلمة صمود يومية';

  @override
  String get reminderAppSubtitle =>
      'ومضة يومية لطيفة من الأمل والراحة تنير طريقك';

  @override
  String get reminderQuickSection => 'تذكيرات سريعة';

  @override
  String get reminderCustomSection => 'اختر أو أنشئ تذكيرك الخاص';

  @override
  String get reminderActiveSection => 'التذكيرات المفعّلة';

  @override
  String get reminderEmojiLabel => 'رمز تعبيري';

  @override
  String get reminderLabelLabel => 'عنوان التذكير';

  @override
  String get reminderAdd => 'إضافة تذكير';

  @override
  String get reminderLimitReached =>
      'يمكنك تفعيل ما يصل إلى 32 تذكيرًا. أوقف أحدها قبل إضافة تذكير آخر.';

  @override
  String get reminderRemove => 'حذف التذكير';

  @override
  String get reminderQuickExercise => 'تمارين رياضية';

  @override
  String get reminderQuickPills => 'تناول الدواء';

  @override
  String get reminderQuickMeditate => 'التأمل';

  @override
  String get reminderQuickWater => 'شرب الماء';

  @override
  String get reminderQuickRead => 'القراءة';

  @override
  String get reminderQuickSleep => 'النوم';

  @override
  String get reminderQuickJournal => 'الكتابة في المفكرة';

  @override
  String get reminderQuickStretch => 'تمارين التمدد';

  @override
  String get reminderQuickBreathe => 'التنفس';

  @override
  String get reminderQuickMusic => 'عزف الموسيقى';

  @override
  String get reminderQuickFriend => 'التواصل مع صديق';
}
