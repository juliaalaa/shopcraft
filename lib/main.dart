import 'package:flutter/material.dart';
import 'package:shopping/home_screen.dart';
import 'package:shopping/signinscreen.dart';
import 'package:shopping/signupscreen.dart';
import 'package:shopping/theme/themelight.dart';
import 'Welcome_Screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: WelcomeScreen.routeName,
      routes: {
        WelcomeScreen.routeName:(context)=>WelcomeScreen(),
        Signinscreen.routeName:(context)=>Signinscreen(),
        Signupscreen.routeName:(context)=>Signupscreen(),
        HomeScreen.routeName:(context)=>HomeScreen(),
      },
      theme: ThemeLightMode.lightMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale('en'),
    );
  }
}