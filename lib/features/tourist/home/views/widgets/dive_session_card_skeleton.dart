import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';

class DiveSessionCardSkeleton extends StatelessWidget {
  const DiveSessionCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: SizeConfig.height * 0.01,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.03,
        vertical: SizeConfig.height * 0.015,
      ),
      decoration: BoxDecoration(
        color: AppColors.thirdColor,
        borderRadius: BorderRadius.circular(SizeConfig.width * 0.03),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: SizeConfig.height * 0.10, // حوالي 80px على شاشة 800px
            width: SizeConfig.width * 0.18, // حوالي 80px على شاشة 440px
            color: AppColors.secondryColor,
          ),
          SizedBox(width: SizeConfig.width * 0.03),
          // نصوص وهمية
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: SizeConfig.height * 0.02,
                  width: double.infinity,
                  color: AppColors.secondryColor,
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                Container(
                  height: SizeConfig.height * 0.018,
                  width: SizeConfig.width * 0.35,
                  color: AppColors.secondryColor,
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                Container(
                  height: SizeConfig.height * 0.018,
                  width: SizeConfig.width * 0.25,
                  color: AppColors.secondryColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
