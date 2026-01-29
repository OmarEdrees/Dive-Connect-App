import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/features/splash/views/widgets/decoration_welcome_text_box.dart';
import 'package:flutter/material.dart';

class OnBoardingScreenBody extends StatelessWidget {
  const OnBoardingScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.onBoardingImage),
          fit: BoxFit.fill,
        ),
      ),
      child: DecorationWelcomeTextBox(),
    );
  }
}
