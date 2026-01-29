import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/constants/app_constants.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/splash/views/widgets/next_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SpalshScreenBody extends StatelessWidget {
  const SpalshScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth,
      height: context.screenHeight,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            AppImages.splashImage,
          ),
          fit: BoxFit.fill,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.screenWidth * 0.05,
            vertical: context.screenHeight * 0.02,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(AppImages.titleWithLogoImage).animate().slideY(
                  begin: -1, end: 0, curve: Curves.easeOut, duration: 800.ms),
              NextButton(
                onPressed: () async {
                  final seenOnboarding = getIt<CacheHelper>()
                          .getData(key: AppConstants.seeOnboardingScreen) ??
                      false;
                  final acceptedDisclaimer = getIt<CacheHelper>()
                          .getData(key: AppConstants.acceptedDisclaimer) ??
                      false;
                  if (!seenOnboarding) {
                    context.pushReplacementNamed(RouteNames.onBoardingScreen);
                  } else if (!acceptedDisclaimer) {
                    context.pushReplacementNamed(RouteNames.disclaimerScreen);
                  } else {
                    context.pushReplacementNamed(RouteNames.SelectUserRole);
                  }
                },
              ).animate().slideY(
                  begin: 1, end: 0, curve: Curves.easeOut, duration: 800.ms),
            ],
          ),
        ),
      ),
    );
  }
}
