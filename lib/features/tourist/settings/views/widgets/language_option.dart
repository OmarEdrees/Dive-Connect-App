import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/settings/models/language_option_model.dart';
import 'package:dive_connect/app/view_models/language_cubit/language_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageOption extends StatelessWidget {
  const LanguageOption({super.key, required this.languageOptionModel});
  final LanguageOptionModel languageOptionModel;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await context
            .read<LocalizationCubit>()
            .changeLanguage(context, languageOptionModel.locale.languageCode);
        context.pop();
        getIt<CacheHelper>().getUserModel()!.role == "diver"
            ? context.pushNamedAndRemoveUntil(RouteNames.diverHomeScreen)
            : context.pushNamedAndRemoveUntil(RouteNames.homeScreen);
        showCustomDialog(
            title: languageOptionModel.language,
            description: languageOptionModel.locale.languageCode,
            dialogType: DialogType.success);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.height * 0.01,
          horizontal: SizeConfig.width * 0.03,
        ),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(languageOptionModel.flag,
                style: AppTextStyles.title24WhiteW500),
            SizedBox(width: SizeConfig.width * 0.02),
            Text(
              languageOptionModel.language,
              style: AppTextStyles.title16White,
            ),
            const Spacer(),
            if (context.locale == languageOptionModel.locale)
              Icon(Icons.check,
                  color: Colors.white70, size: SizeConfig.width * 0.07),
          ],
        ),
      ),
    );
  }
}
