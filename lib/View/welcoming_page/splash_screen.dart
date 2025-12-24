import 'package:flutter/material.dart';
// import 'package:flutter_application_4/View/authentication/login_page.dart';
import 'package:flutter_application_4/View/welcoming_page/my_home_page.dart';
import 'package:flutter_application_4/View/welcoming_page/onbboarding.dart';
import 'package:flutter_application_4/main.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() async {
    await Future.delayed(Duration(seconds: 3), () {});
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) =>boxData!.get("IsLogin") == null ? OnboardingScreen() : MyHomePage(),), // شاشة الرئيسية لتطبيقك
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/imiges/splash/splash.png',height: 150,width: 150,),
            const SizedBox(height: 20),
            Text(
                'كود تايم',
                textAlign: TextAlign.center,
                style:  Theme.of(context).textTheme.titleLarge,
              ),
          ],
        ),
      ),
    );
  }
}
