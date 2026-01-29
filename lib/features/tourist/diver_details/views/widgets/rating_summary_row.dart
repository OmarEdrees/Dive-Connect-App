import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RatingSummaryRow extends StatelessWidget {

  const RatingSummaryRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.star, color: Colors.amber),
        Text(
          "4.9 . 52",
          style: AppTextStyles.title20WhiteColorW700,
        ),
        Text(
          LocaleKeys.text_reviews.tr(),
          style: AppTextStyles.title20WhiteColorW700,
        ),
        Spacer(),
        Text(
          LocaleKeys.view_all.tr(),
          style: AppTextStyles.title16White,
        ),
      ],
    );
  }
}


