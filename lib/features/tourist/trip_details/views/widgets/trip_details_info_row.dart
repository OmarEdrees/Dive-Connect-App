import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TripDetailsInfoRow extends StatelessWidget {
  const TripDetailsInfoRow({
    super.key,
    required this.title,
    required this.imagePath,
  });
  final String title;
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          imagePath,
          width: context.screenWidth * 0.05,
          height: context.screenHeight * 0.03,
        ),
        SizedBox(width: context.screenWidth * 0.02),
        Expanded(
          child: Text(
            title,
            style: AppTextStyles.title18White,
          ),
        ),
      ],
    );
  }
}
