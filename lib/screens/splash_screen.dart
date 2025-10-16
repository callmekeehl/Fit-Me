import 'package:fitme/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';

import '../utils/screen_size.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Wait 3 seconds then navigate to home
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  OnboardingScreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffd2d3d4),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color(0xfff7f7f7),
              /*gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    lightBlue,
                    blueColor
                  ]
              )*/
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: AppMedia.height(context) * 0.4,
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/gif/logo.gif"), fit: BoxFit.contain)
                  ),
                ),
                /*TyperAnimatedTextKit(
                  text: ["Vandal BAR"],
                textStyle: TextStyle(
                  color: whiteColor,
                  fontSize: 40,
                  fontWeight: FontWeight.bold
                ),
                displayFullTextOnTap: true,
              )*/
                /*ScaleAnimatedTextKit(
                text: ["me. Chair"],
                textStyle: TextStyle(
                  fontSize: 40,
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
                duration: Duration(seconds: 3),
              )*/
              ],
            ),
          )
          ,
        ],
      ),
    );
  }
}