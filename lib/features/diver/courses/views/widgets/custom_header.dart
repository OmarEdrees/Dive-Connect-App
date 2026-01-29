import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        color: AppColors.glassBg.withOpacity(0.3),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.glassBorder.withOpacity(1),
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            spreadRadius: 0.5,
            offset: const Offset(0, 2),
            color: Colors.black.withOpacity(0.12),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // CustomIconButton(
          //   icon: Icons.arrow_back_ios_new_rounded,
          //   onPressed: () {
          //     context.popScreen();
          //   },
          // ),
          Text(
            title,
            style: AppTextStyles.title20WhiteColorW700,
          ),
        ],
      ),
    );
  }
}
