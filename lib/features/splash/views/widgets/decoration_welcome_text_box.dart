import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/splash/views/widgets/welcome_text_and_button.dart';
import 'package:flutter/material.dart';

class DecorationWelcomeTextBox extends StatelessWidget {
  const DecorationWelcomeTextBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: context.screenWidth * 0.05,
            vertical: context.screenHeight * 0.01,
          ),
          height: context.screenHeight * 0.5,
          decoration: BoxDecoration(
            color: AppColors.blackColor.withOpacity(0.6),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: WelcomeTextAndButton(),
        ),
      ],
    );
  }
}
