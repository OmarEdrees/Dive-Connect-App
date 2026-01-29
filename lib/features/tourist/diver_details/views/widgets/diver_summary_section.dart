import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/models/diver_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DiverSummarySection extends StatelessWidget {
  final DiverModel diver;
  final BuildContext context;

  const DiverSummarySection({
    super.key,
    required this.diver,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              LocaleKeys.text_summary.tr(),
              style: AppTextStyles.title20WhiteColorW700,
            ),
            Text(
              LocaleKeys.text_about_me.tr(),
              style: AppTextStyles.title16White,
            ),
          ],
        ),
        Container(
          width: double.infinity,
          height: SizeConfig.height * 0.1,
          margin: EdgeInsets.only(
            top: SizeConfig.height * 0.01,
            right: SizeConfig.width * 0.03,
            left: SizeConfig.width * 0.03,
            bottom: SizeConfig.height * 0.02,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.05,
            vertical: SizeConfig.height * 0.02,
          ),
          decoration: BoxDecoration(
            color: AppColors.thirdColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 0.6),
          ),
          child: Text(
            diver.summary ?? LocaleKeys.diver_about_description.tr(),
            style: AppTextStyles.title18White,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
