import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TouristChatsSearchBar extends StatelessWidget {
  const TouristChatsSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.search,
          color: Colors.white,
        ),
        hintText:LocaleKeys.search.tr(),
        filled: true,
        fillColor: AppColors.thirdColor,
        hintStyle: AppTextStyles.title18White,
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 2,
              height: SizeConfig.height * 0.03,
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: Colors.grey.shade300,
                    width: 2,
                  ),
                ),
              ),
            ),
            CustomIconButton(
              icon: Icons.mic_rounded,
              iconColor: Colors.white,
              onPressed: () {},
              size: SizeConfig.width * 0.06,
            ),
          ],
        ),
        border: buildBorder(),
        enabledBorder: buildBorder(),
        focusedBorder: buildBorder(),
      ),
    );
  }

  OutlineInputBorder buildBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.white,
        width: 0.8,
      ),
      borderRadius: BorderRadius.circular(24),
    );
  }
}
