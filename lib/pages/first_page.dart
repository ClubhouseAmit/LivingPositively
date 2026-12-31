import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:mazilon/pages/disclaimer_page.dart';
import 'package:mazilon/features/intro_video/data/intro_video_repository.dart';
import 'package:mazilon/pages/intro_video_page.dart';
import 'package:mazilon/pages/onboarding_page.dart';
import 'package:mazilon/pages/auth_page.dart';

import 'package:mazilon/features/personal_plan/data/phone_models.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:provider/provider.dart';
import 'package:mazilon/menu.dart';

// FirstPage widget determines the correct page to show based on user state.
// Routing order:
//   1. !disclaimerSigned  → DisclaimerPage
//   2. !authDecisionMade  → AuthPage  (login / sign up / skip)
//   3. firsttime          → IntroVideoPage once per install, then
//                           InitialFormProgressIndicator
//   4. else               → Menu
class FirstPage extends StatefulWidget {
  final PhonePageData phonePageData; // Data related to phone page
  final bool
  firsttime; // Flag indicating if this is the first time the user is using the app
  final bool
  hasFilled; // Flag indicating if the user has filled out required forms
  final Function changeLocale;
  const FirstPage({
    super.key,
    required this.firsttime,
    required this.hasFilled,
    required this.changeLocale,
    required this.phonePageData,
  });

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  IntroVideoRepository? get _introVideo =>
      GetIt.instance.isRegistered<IntroVideoRepository>()
      ? GetIt.instance<IntroVideoRepository>()
      : null;

  void _finishIntroVideo() => setState(() => _introVideo?.finishStep());

  @override
  Widget build(BuildContext context) {
    final userInfoProvider = Provider.of<UserInformation>(
      context,
      listen: true,
    );

    if (!userInfoProvider.disclaimerSigned) {
      return DisclaimerPage(changeLocale: widget.changeLocale);
    }

    if (!userInfoProvider.authDecisionMade) {
      return const AuthPage();
    }

    if (widget.firsttime) {
      if (_introVideo?.stepPending ?? false) {
        return IntroVideoPage(onFinished: _finishIntroVideo);
      }
      return InitialFormProgressIndicator(
        phonePageData: widget.phonePageData,
        changeLocale: widget.changeLocale,
      );
    }

    return Menu(
      phonePageData: widget.phonePageData,
      hasFilled: widget.hasFilled,
      changeLocale: widget.changeLocale,
    );
  }
}
