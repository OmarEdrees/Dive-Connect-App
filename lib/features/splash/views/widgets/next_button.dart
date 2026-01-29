import 'package:dive_connect/core/components/custom_elevated_button_with_icon.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NextButton extends StatelessWidget {
  const NextButton({
    super.key,
    required this.onPressed,
    this.enableBorder = true,
  });
  final Function() onPressed;
  final bool enableBorder;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomElevatedButtonWithIcon(
            enableBorder: enableBorder,
            name: LocaleKeys.next.tr(),
            height: context.screenHeight * 0.065,
            width: double.infinity,
            textStyle: AppTextStyles.title22WhiteW500,
            backgroundColor: AppColors.secondryColor,
            onPressed: onPressed,
          ),
        )
      ],
    );
  }
}
