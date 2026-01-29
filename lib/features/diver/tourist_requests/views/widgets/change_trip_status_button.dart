import 'package:dive_connect/core/components/translate_text.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class ChangeTripStatusButton extends StatelessWidget {
  const ChangeTripStatusButton({
    super.key,
    this.onTap,
    required this.actionTitle,
    required this.icon,
  });
  final Function()? onTap;
  final String actionTitle;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Chip(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.02,
          vertical: 0,
        ),
        deleteIcon: Icon(
          icon,
          color: Colors.white,
          size: SizeConfig.width * 0.05,
        ),
        label: TranslateTextWidget(text: 
          actionTitle,
          style: AppTextStyles.title14White600,
        ),
        backgroundColor: AppColors.thirdColor,
      ),
    );
  }
}
