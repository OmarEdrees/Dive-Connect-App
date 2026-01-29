import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class StepTitle extends StatelessWidget {
  const StepTitle({
    super.key,
    required this.title, this.onPressed,
  });
  final String title;
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomIconButton(
          icon: Icons.arrow_back_ios_new_rounded,
          iconColor: Colors.white,
          onPressed:onPressed ,
        ),
        Text(
          title,
          style: AppTextStyles.title22WhiteW600,
          textAlign: TextAlign.center,
        ),
        SizedBox(
          width: context.screenWidth * 0.05,
        )
      ],
    );
  }
}

