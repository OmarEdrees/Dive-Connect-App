import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomElevatedButtonWithIcon extends StatelessWidget {
  const CustomElevatedButtonWithIcon({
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
    this.icon,
  });
  final String name;
  final Function()? onPressed;
  final TextStyle? textStyle;
  final double? hPadding, wPadding;
  final double? height, width;
  final Color? backgroundColor;
  final Color? forgroundColor;
  final bool enableBorder;
  final IconData? icon;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        shape: enableBorder
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.white),
              )
            : null,
        backgroundColor: backgroundColor,
        foregroundColor: forgroundColor,
        fixedSize:
            (width != null && height != null) ? Size(width!, height!) : null,
        padding: EdgeInsets.symmetric(vertical: context.screenHeight * 0.005),
      ),
      onPressed: onPressed,
      label: Text(
        name,
        style: textStyle ?? AppTextStyles.title24PrimaryColorW500,
      ),
      iconAlignment: IconAlignment.end,
      icon: Icon(
        icon ?? Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
    );
  }

  animate() {}
}
