import 'package:fitme/constants/colors.dart';
import 'package:fitme/models/workout.dart';
import 'package:fitme/utils/screen_size.dart';
import 'package:fitme/widgets/workout_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // CATEGORY WIDGET
    Widget buildCat(String label){
      return Container(
        margin: EdgeInsets.symmetric(
          horizontal: 5,
          vertical: 1
        ),
        height: AppMedia.height(context) * 0.1,
        width: AppMedia.width(context) * 0.25,
        decoration: BoxDecoration(
            color: lightBlack,
            borderRadius: BorderRadius.circular(20)
        ),
        child: Center(
          child: Text(label, style: TextStyle(color: greyColor),),
        ),
      );
    }
    // CATEGORY LIST
    List<Widget> catList = [
      buildCat("Full body"),
      buildCat("Upper"),
      buildCat("Lower"),
      buildCat("Handle"),
      buildCat("Back"),

    ];
    
    // Workout list
    List<Workout> wkList = [
      Workout(
        "Burpee and Jump",
        "assets/images/2.png",
        "assets/gif/2.gif",
        5,
        5,
        "A high-intensity full-body move that burns calories fast.\n"
            "It combines strength, cardio, and agility in one motion.\n"
            "Engages legs, arms, core, and shoulders simultaneously.\n"
            "Improves coordination and builds explosive power.\n"
            "Perfect for boosting endurance and stamina quickly.",
      ),
      Workout(
        "Push Ups",
        "assets/images/6.png",
        "assets/gif/6.gif",
        2,
        5,
        "A timeless upper-body exercise for total strength.\n"
            "Targets chest, triceps, shoulders, and core muscles.\n"
            "Helps improve posture and muscular endurance.\n"
            "Can be modified for beginners or advanced levels.\n"
            "Builds a solid foundation for overall fitness.",
      ),
      Workout(
        "Reverse Crunches",
        "assets/images/4.png",
        "assets/gif/4.gif",
        5,
        2,
        "Focuses on the lower abdominal region effectively.\n"
            "Reduces strain on the neck compared to classic crunches.\n"
            "Engages core stability while improving body control.\n"
            "Helps develop stronger and defined lower abs.\n"
            "Ideal for building a lean and balanced midsection.",
      ),
      Workout(
        "Shoulder Stretch",
        "assets/images/7.png",
        "assets/gif/7.gif",
        5,
        10,
        "Relieves shoulder tension after intense workouts.\n"
            "Improves flexibility and range of motion safely.\n"
            "Helps prevent injury and muscle stiffness.\n"
            "Enhances circulation in the upper-body region.\n"
            "Great for warm-up or cool-down sessions.",
      ),
      Workout(
        "Split Jump",
        "assets/images/1.png",
        "assets/gif/1.gif",
        6,
        2,
        "An explosive plyometric move for the lower body.\n"
            "Builds leg power and coordination effectively.\n"
            "Improves balance and athletic performance.\n"
            "Engages glutes, quads, and hamstrings deeply.\n"
            "Perfect for developing speed and agility.",
      ),
      Workout(
        "Squat Reach",
        "assets/images/3.png",
        "assets/gif/3.gif",
        5,
        5,
        "Combines squatting with an overhead reach motion.\n"
            "Activates glutes, legs, shoulders, and core muscles.\n"
            "Enhances flexibility and overall stability.\n"
            "Encourages proper squat form and breathing.\n"
            "A simple yet powerful total-body movement.",
      ),
      Workout(
        "T Plank",
        "assets/images/5.png",
        "assets/gif/5.gif",
        5,
        10,
        "A challenging plank variation for total core strength.\n"
            "Rotating arms form a T shape for balance training.\n"
            "Works shoulders, abs, obliques, and glutes.\n"
            "Improves coordination and spinal stability.\n"
            "Excellent for functional and rotational strength.",
      ),
      Workout(
        "Inner Legs",
        "assets/images/8.png",
        "assets/gif/8.gif",
        8,
        5,
        "Targets the inner thigh muscles effectively.\n"
            "Enhances leg stability and lower-body control.\n"
            "Improves balance and posture with consistent practice.\n"
            "Helps tone and strengthen the adductor muscles.\n"
            "Essential for smooth, controlled lower-body motion.",
      ),
    ];

    // WORKOUT CARD LIST
    List<WorkoutCard> wkCardList = [
      WorkoutCard(workout: wkList[0]),
      WorkoutCard(workout: wkList[1]),
      WorkoutCard(workout: wkList[2]),
      WorkoutCard(workout: wkList[3]),
      WorkoutCard(workout: wkList[4]),
      WorkoutCard(workout: wkList[5]),
      WorkoutCard(workout: wkList[6]),
      WorkoutCard(workout: wkList[7]),
    ];
    return Scaffold(
      backgroundColor: blackColor,
      appBar: AppBar(
        backgroundColor: blackColor,
        // PROFILE PIC
        leading: Container(
          margin: EdgeInsets.symmetric(
            horizontal: 4
          ),
          height: AppMedia.height(context) * 0.04,
          width: AppMedia.width(context) * 0.1,
          decoration: BoxDecoration(
              color: lightBlack,
              shape: BoxShape.circle,
              image: DecorationImage(image: AssetImage("assets/images/pp.png"))
          ),
        ),
        title: Row(
          // NAME AND WELCOME TEXT
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome back", style: TextStyle(color: greyColor, fontSize: 16),),
                Text("Jobby", style: TextStyle(color: Colors.white),)
              ],
            )
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 10
            ),
            padding: EdgeInsets.all(10),
            height: AppMedia.height(context) * 0.05,
            width: AppMedia.width(context) * 0.12,
            decoration: BoxDecoration(
                color: lightBlack,
                shape: BoxShape.circle,
            ),
            child: SvgPicture.asset("assets/icons/notif.svg", color: greyColor,),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: 10
          ),
          child: Column(
            children: [
              SizedBox(height: AppMedia.height(context) * 0.02,),
              // GREAT ORANGE BANNER
              Stack(
                children: [
                  // BG CONTAINER
                  Container(
                    height: AppMedia.height(context) * 0.2,
                    width: AppMedia.width(context),
                    decoration: BoxDecoration(
                        color: orangeColor,
                        borderRadius: BorderRadius.circular(30)
                    ),
                  ),
                  // IMAGE
                  Positioned(
                      right: AppMedia.width(context) * 0.03,
                      child: Container(
                        height: AppMedia.height(context) * 0.2,
                        width: AppMedia.width(context) * 0.5,
                        decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage("assets/images/img.png"), fit: BoxFit.cover)
                        ),
                      )
                  ),

                  // TEXT COLUMN
                  Positioned(
                      top: AppMedia.height(context) * 0.02,
                      left: AppMedia.width(context) * 0.05,
                      child: Container(
                        height: AppMedia.height(context) * 0.2,
                        width: AppMedia.width(context) * 0.5,
                        decoration: BoxDecoration(
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("We have new challenge", style: TextStyle(color: Colors.white, fontSize: 16),),
                            RichText(
                                text: TextSpan(
                                    children: [
                                      TextSpan(
                                          text: "200",
                                          style: TextStyle(fontSize: 50, height: 1.2, fontWeight: FontWeight.w600)
                                      ),
                                      TextSpan(
                                          text: " Step"
                                      )
                                    ]
                                )
                            ),

                            SizedBox(height: AppMedia.height(context) * 0.01,),
                            // JOIN CHALLENGE BUTTON
                            Container(
                              height: AppMedia.height(context) * 0.05,
                              width: AppMedia.width(context) * 0.3,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15)
                              ),
                              child: Center(
                                child: Text("Join Challenge"),
                              ),
                            )
                          ],
                        ),
                      )
                  )

                ],
              ),
              SizedBox(height: AppMedia.height(context) * 0.02,),

              // CATEGORY LIST
              SizedBox(
                height: AppMedia.height(context) * 0.12,
                width: AppMedia.width(context),
                child: ListView.builder(
                    itemCount: catList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index){
                      return catList[index];
                    }
                ),
              ),
              SizedBox(height: AppMedia.height(context) * 0.04,),

              // RECOMMENDED ROW AND SEE ALL BUTTON
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Recommended Workout", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),),
                  TextButton(
                      onPressed: (){},
                      child: Text("See All", style: TextStyle(color: orangeColor),)
                  )
                ],
              ),

              SizedBox(height: AppMedia.height(context) * 0.03,),

              // WORKOUT LIST
              SizedBox(
                height: AppMedia.height(context),
                width: AppMedia.width(context),
                child: ListView.builder(
                    itemCount: wkCardList.length,
                    physics: NeverScrollableScrollPhysics(), // disable inner scroll
                    itemBuilder: (context, index){
                      return wkCardList[index];
                    }
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
