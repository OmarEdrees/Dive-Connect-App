import 'package:dive_connect/core/utilies/assets/svgs/app_svgs.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DiverStatsCard extends StatelessWidget {

  const DiverStatsCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: context.screenHeight * 0.01,
        right: context.screenWidth * 0.03,
        left: context.screenWidth * 0.03,
        bottom: context.screenHeight * 0.01,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: context.screenWidth * 0.05,
        vertical: context.screenHeight * 0.03,
      ),
      decoration: BoxDecoration(
        color: AppColors.thirdColor,
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: Colors.white, width: 0.6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              SvgPicture.asset(
                AppSvgs.dives,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                height: context.screenHeight * 0.005,
              ),
              Text(
                "18",
                style: AppTextStyles.title18WhiteBold,
              ),
              Text(
                LocaleKeys.text_number_of_dives.tr(),
                style: AppTextStyles.title18WhiteBold,
              ),
            ],
          ),
          Column(
            children: [
              SvgPicture.asset(
                AppSvgs.sites,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                height: SizeConfig.height * 0.005,
              ),
              Text(
                "15",
                style: AppTextStyles.title18WhiteBold,
              ),
              Text(
                LocaleKeys.text_visited_sites.tr(),
                style: AppTextStyles.title18WhiteBold,
              ),
            ],
          )
        ],
      ),
    );
  }
}

