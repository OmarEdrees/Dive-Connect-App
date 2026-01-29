import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.name,
    this.onPressed,
    this.textStyle,
    this.hPadding,
    this.wPadding,
    this.height,
    this.width,
    this.backgroundColor,
    this.forgroundColor,
    this.enableBorder = false,
  });
  final String name;
  final Function()? onPressed;
  final TextStyle? textStyle;
  final double? hPadding, wPadding;
  final double? height, width;
  final Color? backgroundColor;
  final Color? forgroundColor;
  final bool enableBorder;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: enableBorder
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.white),
              )
            : null,
        backgroundColor: backgroundColor ?? AppColors.secondryColor,
        foregroundColor: forgroundColor,
        fixedSize:
            (width != null && height != null) ? Size(width!, height!) : null,
        padding: EdgeInsets.symmetric(
            vertical: hPadding ?? context.screenHeight * 0.015,
            horizontal: wPadding ?? context.screenWidth * 0.02),
      ),
      onPressed: onPressed,
      // iconAlignment: IconAlignment.end,
      child: Center(
        child: Text(
          name,
          style: textStyle ?? AppTextStyles.title24PrimaryColorW500,
        ),
      ),
    ).animate().fade(duration: 500.ms).scale(delay: 300.ms);
  }

  animate() {}
}
