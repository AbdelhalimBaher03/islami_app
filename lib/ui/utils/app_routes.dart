import 'package:flutter/material.dart';
import 'package:islami_app/ui/screens/onboarding/on_boarding_screen.dart';
import '../screens/home/home.dart';
import '../screens/home/tabs/quran/sura_dm.dart';
import '../screens/sura_details_screen/sura_details_screen.dart';

abstract final class AppRoutes {
  static homeRoute() => MaterialPageRoute(builder: (_) => HomeScreen());

  static suraDetailsRoute(SuraDM sura) =>
      MaterialPageRoute(builder: (_) => SuraDetailsScreen(suraDM: sura));

  static onboardingRoute() => MaterialPageRoute(builder: (_) => OnBoardingScreen());
}
