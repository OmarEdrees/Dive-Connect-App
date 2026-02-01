import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/course_details/views/screens/course_details_screen.dart';
import 'package:dive_connect/features/diver/courses/models/course_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course});
  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    final imgHeight = SizeConfig.height * 0.23; // بدل 180
    final radius = SizeConfig.width * 0.055; // بدل 22
    final iconSize = SizeConfig.width * 0.045; // بدل 18
    final paddingH = SizeConfig.width * 0.035; // بدل 14
    final paddingV = SizeConfig.height * 0.015; // بدل 12
    final tagPaddingV = SizeConfig.height * 0.008;
    final tagPaddingH = SizeConfig.width * 0.03;

    return GestureDetector(
      onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseDetailScreen(course: course),
          )),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.012),
        decoration: BoxDecoration(
          color: AppColors.thirdColor.withOpacity(0.95),
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: SizeConfig.width * 0.03,
              offset: Offset(0, SizeConfig.height * 0.007),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- IMAGE ----------------
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(radius),
                topRight: Radius.circular(radius),
              ),
              child: Stack(
                children: [
                  Image.network(
                    course.imageUrl ?? "",
                    height: imgHeight,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  // Overlay gradient
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.55),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ---------------- PRICE TAG ----------------
                  Positioned(
                    bottom: SizeConfig.height * 0.015,
                    right: SizeConfig.width * 0.03,
                    child: _buildPriceTag(
                      course,
                      tagPaddingH,
                      tagPaddingV,
                      radius,
                    ),
                  ),
                ],
              ),
            ),

            // ---------------- INFO ----------------
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: paddingH,
                vertical: paddingV,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.title18WhiteW500,
                  ),
                  SizedBox(height: SizeConfig.height * 0.01),
                  Row(
                    children: [
                      Icon(Icons.timer, color: Colors.white70, size: iconSize),
                      SizedBox(width: SizeConfig.width * 0.015),
                      Text(
                        "${course.duration ?? "0"} ${LocaleKeys.diver_Hours.tr()}",
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: SizeConfig.width * 0.034),
                      ),
                      const Spacer(),
                      Icon(Icons.layers, color: Colors.white70, size: iconSize),
                      SizedBox(width: SizeConfig.width * 0.015),
                      Text(
                        "${course.lecturesCount} ${LocaleKeys.diver_lectures.tr()}",
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: SizeConfig.width * 0.034),
                      ),
                    ],
                  ),
                  if (course.level != null) ...[
                    SizedBox(height: SizeConfig.height * 0.015),
                    Row(
                      children: [
                        Icon(Icons.auto_graph,
                            color: Colors.white70, size: iconSize),
                        SizedBox(width: SizeConfig.width * 0.015),
                        Text(
                          course.level!,
                          style: TextStyle(
                              color: Colors.white70,
                              fontSize: SizeConfig.width * 0.034),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------- PRICE TAG WITHOUT DISCOUNT -------------------------------
  Widget _buildPriceTag(
      CourseModel course, double hPad, double vPad, double radius) {
    if (course.isFree) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
        decoration: BoxDecoration(
          color: Colors.green.shade600,
          borderRadius: BorderRadius.circular(radius * 0.6),
        ),
        child: Text(
          LocaleKeys.diver_FREE.tr(),
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: SizeConfig.width * 0.032,
          ),
        ),
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(radius * 0.6),
      ),
      child: Text(
        "${course.price ?? 0} EGP",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: SizeConfig.width * 0.032,
        ),
      ),
    );
  }
}
