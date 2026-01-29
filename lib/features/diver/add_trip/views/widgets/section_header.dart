import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.02),
      child: Text(title, style: AppTextStyles.title20WhiteColorW700),
    );
  }
}

