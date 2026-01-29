import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.screenWidth * 0.02,
        vertical: context.screenHeight * 0.01,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomIconButton(
            icon: Icons.arrow_back_ios_outlined,
            iconColor: Colors.white,
            onPressed: () => Navigator.pop(context),
          ),
          Text(
            title,
            style: AppTextStyles.title24WhiteW500,
          ),
          SizedBox(
            width: context.screenWidth * 0.05,
          )
        ],
      ),
    );
  }
}
