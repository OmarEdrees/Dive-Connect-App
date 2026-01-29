import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class HomeScreenHeader extends StatelessWidget {
  const HomeScreenHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          AppImages.titleImage,
          width: context.screenWidth * 0.23,
          fit: BoxFit.contain,
        ),
        Text(
          "${LocaleKeys.hi.tr()} ${(getIt<CacheHelper>().getUserModel()!.name).split(" ").first}!",
          style: AppTextStyles.title24WhiteW900,
        ),
        CustomIconButton(
          icon: Icons.filter_list_sharp,
          iconColor: Colors.white,
          onPressed: () {},
          size: context.screenWidth * 0.08,
        ),
      ],
    );
  }
}
