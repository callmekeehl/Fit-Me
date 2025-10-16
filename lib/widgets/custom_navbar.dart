import 'package:fitme/constants/colors.dart';
import 'package:fitme/screens/home_screen.dart';
import 'package:fitme/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomNavbar extends StatefulWidget {
  const CustomNavbar({super.key});

  @override
  State<CustomNavbar> createState() => _CustomNavbarState();
}

class _CustomNavbarState extends State<CustomNavbar> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {

    // PAGE LIST
    List<Widget> pageList = [
      HomeScreen(),
      Center(child: Text("Completed Page", style: TextStyle(color: Colors.white),),),
      Center(child: Text("Calendar Page", style: TextStyle(color: Colors.white),),),
      Center(child: Text("Profile Page", style: TextStyle(color: Colors.white),),)
    ];

    void selectPage(int index){
      setState(() {
        selectedIndex = index;
      });
    }

    Widget buildNavItem(String icon, int index){
      return GestureDetector(
        onTap: ()=> selectPage(index),
        child: Container(
          padding: EdgeInsets.all(15),
          height: AppMedia.height(context) * 0.07,
          width: AppMedia.width(context) * 0.2,
          decoration: BoxDecoration(
              color: selectedIndex==index? orangeColor : Colors.transparent,
              borderRadius: BorderRadius.circular(50)
          ),
          child: SvgPicture.asset(icon, color:selectedIndex==index? Colors.white : greyColor,),
        ),
      );
    }
    return Scaffold(
      extendBody: true,
      backgroundColor: blackColor,
      body: pageList[selectedIndex],
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(
          bottom: AppMedia.height(context) * 0.02,
          left: AppMedia.width(context) * 0.015,
          right: AppMedia.width(context) * 0.015,

        ),
        padding: EdgeInsets.symmetric(
          horizontal: 10
        ),
        height: AppMedia.height(context) * 0.09,
        width: AppMedia.width(context) * 0.9,
        decoration: BoxDecoration(
          color: lightBlack,
          borderRadius: BorderRadius.circular(50)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildNavItem("assets/icons/home.svg", 0),
            buildNavItem("assets/icons/folder.svg", 1),
            buildNavItem("assets/icons/calendar.svg", 2),
            buildNavItem("assets/icons/profile.svg", 3)

          ],
        ),
      ),
    );
  }
}
