import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton(
      {super.key, this.onPressed, required this.icon, this.iconColor, this.size, this.background});
  final Function()? onPressed;
  final IconData icon;
  final Color? iconColor;
  final Color? background;
  final double? size;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: background,
      ),
      icon: Icon(
        size: size,
        icon,
        color: iconColor ?? AppColors.primaryColor,
      ),
    );
  }
}
