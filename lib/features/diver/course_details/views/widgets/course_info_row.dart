import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CourseInfoRow extends StatelessWidget {
  const CourseInfoRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });
  final IconData icon;
  final String title, value;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.04),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 0.5),
        borderRadius: BorderRadius.circular(20),
        color: AppColors.thirdColor.withOpacity(0.8),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          icon,
          color: Colors.white,
          size: SizeConfig.width * 0.07,
        ),
        title: Text(
          title,
          style: AppTextStyles.title20WhiteW500,
        ),
        trailing: Text(
          value,
          style: AppTextStyles.title18White,
        ),
      ),
    );
  }
}
