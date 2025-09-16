import 'package:flutter/cupertino.dart';
import 'package:islami_app/features/main_layout/main_layout.dart';
import 'package:islami_app/features/splash/splash.dart';
import 'package:islami_app/features/sura_details/sura_details_screen.dart';

class RouteManager{
  static const String splash="/splash";
  static const String mainLayout="/mainLayout";
  static const String suraDetails="/suraDetails";

  static Map<String, WidgetBuilder> routes={
    splash: (context) => Splash(),
    mainLayout: (context) => MainLayout(),
    suraDetails:(context) => SuraDetailsScreen(),
  };
}