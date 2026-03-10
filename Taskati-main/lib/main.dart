import 'package:flutter/material.dart';
import 'package:taskati/Core/constants/app_fonts.dart';
import 'package:taskati/Feature/splash/page/splash.dart';
import 'package:taskati/Feature/upload/page/complete_profile.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: AppFonts.Lexend,
      ),
      debugShowCheckedModeBanner: false,
      home: Splash(),
    );
  }
}
