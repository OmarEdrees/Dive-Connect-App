import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomTitleWithViewAll extends StatelessWidget {
  const CustomTitleWithViewAll({
    super.key,
    required this.title,
    this.onTap,
  });

  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: AppTextStyles.title20WhiteW500,
        ),
        const Spacer(),
        GestureDetector(
          onTap: onTap,
          child: Text(
           LocaleKeys.view_all.tr(),
            style: AppTextStyles.title16White,
          ),
        ),
      ],
    );
  }
}
