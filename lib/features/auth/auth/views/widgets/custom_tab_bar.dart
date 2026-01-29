
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/custom_tap.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.screenWidth * 0.1,
        vertical: context.screenHeight * 0.01,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        child: TabBar(
          dividerHeight: 0,
          labelStyle: AppTextStyles.title20WhiteW500,
          padding: EdgeInsets.symmetric(
            horizontal: context.screenWidth * 0.008,
            vertical: context.screenHeight * 0.005,
          ),
          labelPadding: EdgeInsets.zero,
          indicator: BoxDecoration(
            color: AppColors.secondryColor,
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          tabs: [
            CustomTab(
              title: LocaleKeys.log_in.tr(),
            ),
            CustomTab(
              title: LocaleKeys.sign_up.tr(),
            ),
          ],
        ),
      ),
    );
  }
}
