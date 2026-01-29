import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/constants/app_constants.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/splash/views/widgets/next_button.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WelcomeTextAndButton extends StatelessWidget {
  const WelcomeTextAndButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(
          LocaleKeys.welcome.tr(),
          style: AppTextStyles.title48WhiteW800.copyWith(height: 1),
        ),
        SizedBox(
          height: context.screenHeight * 0.25,
          child: Center(
            child: SingleChildScrollView(
              child: Text(
                LocaleKeys.beneath_ocean.tr(),
                style: AppTextStyles.title18GreyW500,
              ),
            ),
          ),
        ),
        NextButton(
          onPressed: () async {
            await getIt<CacheHelper>()
                .saveData(key: AppConstants.seeOnboardingScreen, value: true);
            context.pushNamed(RouteNames.disclaimerScreen);
          },
        )
            .animate()
            .slideY(begin: 1, end: 0, curve: Curves.easeOut, duration: 800.ms),
      ],
    );
  }
}
