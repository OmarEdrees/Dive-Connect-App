import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class SosOptionButton extends StatelessWidget {
  const SosOptionButton({
    super.key,
    required this.image,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  final String image;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.04,
          vertical: SizeConfig.height * 0.01,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Image.asset(image),
            SizedBox(width: SizeConfig.width * 0.02),
            Text(
              text,
              style: AppTextStyles.title18Black,
            ),
            const Spacer(),
            isSelected
                ? Icon(Icons.check_circle, color: AppColors.thirdColor)
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}