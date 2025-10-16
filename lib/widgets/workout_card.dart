import 'package:fitme/models/workout.dart';
import 'package:fitme/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class WorkoutCard extends StatelessWidget {
  const WorkoutCard({super.key, required this.workout});
  final Workout workout;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(
            context,
            PageTransition(
                type: PageTransitionType.size,
              alignment: Alignment.center,
              duration: Duration(milliseconds: 500),
              child: DetailScreen(workout: workout)
            )
        );
      },
      child: Container(
        margin: EdgeInsets.only(
            bottom: AppMedia.height(context) * 0.02
        ),
        height: AppMedia.height(context) * 0.1,
        width: AppMedia.width(context),
        decoration: BoxDecoration(
          color: lightBlack,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            // EXERCISE IMAGE
            Container(
              height: AppMedia.height(context) * 0.1,
              width: AppMedia.width(context) * 0.25,
              decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(image: AssetImage(workout.img), fit: BoxFit.cover)
              ),
            ),
            SizedBox(width: AppMedia.width(context) * 0.03,),
            // TEXT COLUMN
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // EXERCISE NAME
                Text(workout.name, style: TextStyle(color: Colors.white, fontSize: 17),),

                // MINUTE AND REPETITION ROW
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${workout.rep} Repetitions", style: TextStyle(color: greyColor),),
                    SizedBox(width: AppMedia.width(context) * 0.03,),
                    Text("${workout.min} Minutes", style: TextStyle(color: greyColor),),

                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
