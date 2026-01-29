import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/course_details/views/widgets/course_info_row.dart';
import 'package:flutter/material.dart';

class OverViewTab extends StatelessWidget {
  const OverViewTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: SizeConfig.height * 0.01,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CourseInfoRow(
            icon: Icons.timer,
            title: "Hours",
            value: "23",
          ),
          CourseInfoRow(
            icon: Icons.numbers,
            title: "Divers",
            value: "55",
          ),
          CourseInfoRow(
            icon: Icons.person,
            title: "Instructors",
            value: "10",
          ),
          CourseInfoRow(
            icon: Icons.note,
            title: "Lecturers In Academy",
            value: "10",
          ),
          CourseInfoRow(
            icon: Icons.person,
            title: "Sections At Sea",
            value: "5",
          ),
        ],
      ),
    );
  }
}