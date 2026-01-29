import 'package:dive_connect/features/diver/courses/views/widgets/courses_screen_body.dart';
import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CoursesScreenBody(),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: AppColors.kSecondryColor,
      //   onPressed: () {
      //     context.pushScreen(RouteNames.addCourseScreen);
      //   },
      //   child: Icon(Icons.add, color: Colors.white),
      // ),
    );
  }
}



