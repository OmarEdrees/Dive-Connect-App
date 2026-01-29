import 'package:dive_connect/core/components/translate_text.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/models/diver_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DiverCard extends StatelessWidget {
  const DiverCard({super.key, required this.diver});
  final DiverModel diver;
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
            Image.network(
              diver.profileImageUrl,
              fit: BoxFit.fill,
              height: context.screenHeight * 0.15,
              width: context.screenWidth * 0.45,
            ),
            Padding(
              padding: EdgeInsets.only(
                top: context.screenHeight * 0.005,
                bottom: context.screenHeight * 0.005,
                right: context.screenWidth * 0.02,
                left: context.screenWidth * 0.02,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TranslateTextWidget(
                          text: diver.fullName,
                          style: AppTextStyles.title18WhiteBold,
                          maxLines: 1,
                        ),
                      ),
                      SizedBox(width: context.screenWidth * 0.02),
                      Icon(
                        Icons.circle,
                        size: context.screenWidth * 0.03,
                        color: Colors.green,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      SizedBox(width: context.screenWidth * 0.01),
                      Text("4.5", style: AppTextStyles.title16White),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.white),
                      Expanded(
                        child: TranslateTextWidget(
                          text: diver.divingLocations.replaceAll('[', '').replaceAll(']', ''),
                          style: AppTextStyles.title16White,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "${diver.divingExperienceYears} ${LocaleKeys.years_experience.tr()} ",
                    style: AppTextStyles.title14White300,
                    maxLines: 2,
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
