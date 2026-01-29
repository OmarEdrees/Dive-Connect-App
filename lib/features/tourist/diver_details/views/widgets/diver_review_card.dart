import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DiverReviewCard extends StatelessWidget {
  const DiverReviewCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        bottom: SizeConfig.height * 0.02,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.03,
        vertical: SizeConfig.height * 0.015,
      ),
      decoration: BoxDecoration(
        color: AppColors.thirdColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 0.6),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(AppImages.diverProfileImage),
              ),
              SizedBox(width: SizeConfig.width * 0.02),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "John Doe",
                    style: AppTextStyles.title12White500,
                  ),
                  SizedBox(height: SizeConfig.height * 0.005),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.width * 0.003,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.thirdColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white, width: 0.6),
                    ),
                    child: Text(
                      LocaleKeys.text_three_time_dive.tr(),
                      style:
                          AppTextStyles.title12White300.copyWith(fontSize: 10),
                    ),
                  )
                ],
              ),
              Spacer(),
              Text(
                "5",
                style: AppTextStyles.title12White500,
              ),
              ...List.generate(5, (index) {
                return Icon(
                  Icons.star,
                  color: Colors.amber,
                );
              })
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              top: SizeConfig.height * 0.01,
              left: SizeConfig.width * 0.02,
              right: SizeConfig.width * 0.02,
            ),
            child: Text(
              LocaleKeys.text_sample_review.tr(),
              style: AppTextStyles.title12White500,
            ),
          )
        ],
      ),
    );
  }
}
