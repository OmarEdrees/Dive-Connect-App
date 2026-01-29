import 'package:flutter/material.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';

class DiverCardSkeleton extends StatelessWidget {
  const DiverCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.screenWidth * 0.45,
      child: Card(
        clipBehavior: Clip.antiAlias,
        color: AppColors.thirdColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // صورة وهمية
            Container(
              height: context.screenHeight * 0.15,
              width: context.screenWidth * 0.45,
              color: AppColors.secondryColor,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.screenWidth * 0.02,
                vertical: context.screenHeight * 0.01,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: context.screenHeight * 0.022,
                          color: AppColors.secondryColor,
                        ),
                      ),
                      SizedBox(width: context.screenWidth * 0.02),
                      Container(
                        height: context.screenWidth * 0.03,
                        width: context.screenWidth * 0.03,
                        decoration: BoxDecoration(
                          color: AppColors.secondryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.screenHeight * 0.01),
                  Row(
                    children: [
                      Container(
                        height: context.screenHeight * 0.022,
                        width: context.screenHeight * 0.022,
                        color: AppColors.secondryColor,
                      ),
                      SizedBox(width: context.screenWidth * 0.01),
                      Container(
                        height: context.screenHeight * 0.02,
                        width: context.screenWidth * 0.08,
                        color: AppColors.secondryColor,
                      ),
                    ],
                  ),
                  SizedBox(height: context.screenHeight * 0.01),
                  Row(
                    children: [
                      Container(
                        height: context.screenHeight * 0.022,
                        width: context.screenHeight * 0.022,
                        color: AppColors.secondryColor,
                      ),
                      SizedBox(width: context.screenWidth * 0.01),
                      Expanded(
                        child: Container(
                          height: context.screenHeight * 0.02,
                          color: AppColors.secondryColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.screenHeight * 0.01),
                  Container(
                    height: context.screenHeight * 0.035,
                    width: double.infinity,
                    color: AppColors.secondryColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
