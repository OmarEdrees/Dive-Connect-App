import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RatingProgressRow extends StatelessWidget {
  final int stars;
  final BuildContext context;

  const RatingProgressRow({
    super.key,
    required this.stars,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Text(
            _getRatingText(stars),
            style: AppTextStyles.title16White,
          ),
          SizedBox(width: SizeConfig.width * 0.02),
          Expanded(
            child: LinearProgressIndicator(
              value: _getProgressValue(stars),
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                AppColors.primaryColor,
              ),
            ),
          ),
          SizedBox(width: SizeConfig.width * 0.02),
          Text(
            "${_getCount(stars)}",
            style: AppTextStyles.title16White,
          ),
        ],
      ),
    );
  }

  String _getRatingText(int stars) {
    switch (stars) {
      case 5:
        return LocaleKeys.rating_5_stars.tr();
      case 4:
        return LocaleKeys.rating_4_stars.tr();
      case 3:
        return LocaleKeys.rating_3_stars.tr();
      case 2:
        return LocaleKeys.rating_2_stars.tr();
      case 1:
        return LocaleKeys.rating_1_star.tr();
      default:
        return "$stars ★";
    }
  }

  double _getProgressValue(int stars) {
    return 0.7; // Example
  }

  int _getCount(int stars) {
    return 25; // Example
  }
}
