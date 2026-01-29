import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PlaceholderTabContent extends StatelessWidget {
  final String tabName;

  const PlaceholderTabContent({super.key, required this.tabName});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "$tabName ${LocaleKeys.content_coming_soon.tr()}",
        style: AppTextStyles.title16White,
      ),
    );
  }
}