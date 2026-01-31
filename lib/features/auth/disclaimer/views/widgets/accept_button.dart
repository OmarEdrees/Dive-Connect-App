import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/constants/app_constants.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AcceptButton extends StatelessWidget {
  const AcceptButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomElevatedButton(
      name: LocaleKeys.auth_Accept.tr(),
      hPadding: SizeConfig.width * 0.04,
      backgroundColor: AppColors.primaryColor,
      textStyle: AppTextStyles.title20WhiteW500,
      onPressed: () async {
        await getIt<CacheHelper>()
            .saveData(key: AppConstants.acceptedDisclaimer, value: true);
        context.pushReplacementNamed(RouteNames.SelectUserRole);
      },
    );
  }
}
