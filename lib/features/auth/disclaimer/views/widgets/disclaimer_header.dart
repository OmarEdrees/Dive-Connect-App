import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DisclaimerHeader extends StatelessWidget {
  const DisclaimerHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.04,
        vertical: SizeConfig.height * 0.01,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Image.asset(
            AppImages.logo,
            height: SizeConfig.height * 0.2,
            errorBuilder: (context, error, stackTrace) => Icon(
              Icons.scuba_diving,
              color: Colors.white,
              size: SizeConfig.width * 0.2,
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(
                Icons.shield,
                color: Colors.white,
                size: SizeConfig.width * 0.1,
              ),
              Text(
                '${LocaleKeys.auth_LegalDisclaimer.tr()}\n${LocaleKeys.auth_DiveConnectNow.tr()}',
                textAlign: TextAlign.center,
                style: AppTextStyles.title24WhiteBold,
              ),
              Icon(
                Icons.balance,
                color: Colors.white,
                size: SizeConfig.width * 0.1,
              ),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.02),
        ],
      ),
    );
  }
}
