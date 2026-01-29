import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:flutter/material.dart';

class CustomGradientBody extends StatelessWidget {
  const CustomGradientBody({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.homeBackgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: child,
      ),
    );
  }
}
