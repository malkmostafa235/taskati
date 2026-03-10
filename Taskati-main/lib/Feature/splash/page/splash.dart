import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:taskati/Core/constants/app_assets.dart';
import 'package:taskati/Core/functions/navigation.dart';
import 'package:taskati/Core/stayels/text_styles.dart';
import 'package:taskati/Feature/upload/page/complete_profile.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 4), () {
      pushReplacment(context, CompleteProfile());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(AppAssets.taskLogo),
            SizedBox(height: 12),
            Text('Taskati', style: TextStyles.headline),
            SizedBox(height: 15),
            Text('It’s time to get organized'),
          ],
        ),
      ),
    );
  }
}
