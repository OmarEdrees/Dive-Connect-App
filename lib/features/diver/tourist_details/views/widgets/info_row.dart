import 'package:dive_connect/core/components/translate_text.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.color,
  });
  final IconData icon;
  final String title;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.01),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: SizeConfig.width * 0.08),
          SizedBox(width: SizeConfig.width * 0.02),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.title18WhiteBold),
                SizedBox(height: SizeConfig.height * 0.005),
                TranslateTextWidget(
                    text: value, style: AppTextStyles.title16White70),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
