import 'package:fitme/constants/colors.dart';
import 'package:fitme/screens/home_screen.dart';
import 'package:fitme/utils/screen_size.dart';
import 'package:fitme/widgets/custom_navbar.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackColor,
      body: Stack(
        children: [

          // BG CONTAINER
          Container(
            height: AppMedia.height(context),
            width: AppMedia.width(context),
            color: blackColor,
          ),

          // COVER PIC
          Container(
            height: AppMedia.height(context) * 0.7,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("assets/images/cover.jpg"), fit: BoxFit.cover)
            ),
          ),

          // GRADIENT CONTAINER
          Container(
            height: AppMedia.height(context) * 0.7,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topRight,
                  colors: [
                    blackColor,
                    Colors.transparent,
                  ],
                ),
            ),
          ),

          // TEXT COLUMN
          Positioned(
            left: AppMedia.width(context) * 0.04,
              right: AppMedia.width(context) * 0.04,
              bottom: AppMedia.height(context) * 0.03,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Make your", style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),),
                  Text("body healthier", style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "and",
                          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)
                        ),
                        TextSpan(
                          text: " stronger",
                          style: TextStyle(fontSize: 40, color: orangeColor, fontWeight: FontWeight.bold)
                        )
                      ]
                    )
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.02,),
                  Text("Sport is a form of physical activity that is usually competitive "
                      "with the aim of increasing physical abilities and skills",
                    style: TextStyle(fontSize: 16.5, color: greyColor),
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.05,),
                  // NEXT BUTTON
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, PageTransition(
                          type: PageTransitionType.leftToRightWithFade,
                        alignment: Alignment.center,
                        child: CustomNavbar(),
                        duration: const Duration(milliseconds: 700),
                      )
                      );
                    },
                    child: Container(
                      height: AppMedia.height(context) * 0.08,
                      width: AppMedia.width(context) * 0.5,
                      decoration: BoxDecoration(
                          color: orangeColor,
                          borderRadius: BorderRadius.circular(40)
                      ),
                      child: Center(
                        child: Text("Get started", style: TextStyle(fontSize: 18, color: Colors.white),),
                      ),
                    ),
                  )
                ],
              )
          )
        ],
      ),
    );
  }
}
