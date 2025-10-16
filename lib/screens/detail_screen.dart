import 'package:fitme/constants/colors.dart';
import 'package:fitme/models/workout.dart';
import 'package:fitme/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.workout});
  final Workout workout;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackColor,
      appBar: AppBar(
        backgroundColor: blackColor,
        leading: GestureDetector(
          onTap: ()=>Navigator.pop(context),
          child: Container(
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.all(8),
            height: AppMedia.height(context) * 0.05,
            width: AppMedia.width(context) * 0.1,
            decoration: BoxDecoration(
              color: lightBlack,
              shape: BoxShape.circle
            ),
            child: SvgPicture.asset("assets/icons/back.svg", color: greyColor,),
          ),
        ),
        title: Text("Detail Workout", style: TextStyle(color: Colors.white),),
        actions: [
          Container(
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.all(8),
            height: AppMedia.height(context) * 0.05,
            width: AppMedia.width(context) * 0.1,
            decoration: BoxDecoration(
                color: lightBlack,
                shape: BoxShape.circle
            ),
            child: SvgPicture.asset("assets/icons/menu.svg", color: greyColor,),
          ),
        ],
      ),
      body: Column(
        children: [
          // WORKOUT CONTAINER
          Container(
            height: AppMedia.height(context) * 0.4,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20)
            ),
            child: Image.asset(widget.workout.gif, fit: BoxFit.cover,),
          ),
          
          // INFO CONTENT
          SizedBox(
            height: AppMedia.height(context) * 0.45,
            width: AppMedia.width(context),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.workout.name, style: TextStyle(fontSize: 25, color: Colors.white),),
                          Row(
                            children: [
                              Text("${widget.workout.rep} Repetitions", style: TextStyle(color: greyColor),),
                              SizedBox(width: AppMedia.width(context) * 0.03,),
                              Text("${widget.workout.min} Minutes", style: TextStyle(color: greyColor),)

                            ],
                          )
                        ],
                      ),
                      Container(
                          margin: EdgeInsets.all(5),
                          padding: EdgeInsets.all(8),
                          height: AppMedia.height(context) * 0.05,
                          width: AppMedia.width(context) * 0.1,
                          decoration: BoxDecoration(
                              color: lightBlack,
                              shape: BoxShape.circle
                          ),
                          child: Center(
                            child: GestureDetector(
                              child: Icon(Icons.favorite_border, color: Colors.white,),
                            ),
                          )
                      ),
                    ],
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.01,),
                  Text(widget.workout.desc, style: TextStyle(color: greyColor, fontSize: 16),),
                  Container(
                    height: AppMedia.height(context) * 0.08,
                    width: AppMedia.width(context) * 0.8,
                    decoration: BoxDecoration(
                        color: orangeColor,
                        borderRadius: BorderRadius.circular(50)
                    ),
                    child: Center(
                      child: Text("Start Training", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
