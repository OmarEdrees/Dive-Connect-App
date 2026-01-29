import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/profile/models/profile_option_model.dart';
import 'package:dive_connect/features/tourist/settings/views/widgets/settings_list.dart';
import 'package:dive_connect/features/tourist/settings/views/widgets/settings_screen_app_bar.dart';
import 'package:dive_connect/features/tourist/settings/views/widgets/show_languages_bottom_sheet_body.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SettingsScreenBody extends StatelessWidget {
  const SettingsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final List<OptionItemModel> accountOptions = [
      OptionItemModel(
        title: LocaleKeys.profile_settings.tr(),
        icon: Icons.person_2_outlined,
        onTap: () {},
      ),
      OptionItemModel(
        title: LocaleKeys.change_password.tr(),
        icon: Icons.password_outlined,
        onTap: () {},
      ),
    ];

    final List<OptionItemModel> moreOptions = [
      OptionItemModel(
        title: LocaleKeys.terms_conditions.tr(),
        icon: Icons.settings,
        onTap: () {
          context.pushNamed(RouteNames.termsAndConditionsScreen);
        },
      ),
      OptionItemModel(
        title: LocaleKeys.privacy_policy.tr(),
        icon: Icons.privacy_tip_outlined,
        onTap: () {
          context.pushNamed(RouteNames.privacyAndPolicyScreen);
        },
      ),
      OptionItemModel(
        title: LocaleKeys.about.tr(),
        icon: Icons.info_outline,
        onTap: () {
          context.pushNamed(RouteNames.aboutScreen);
        },
      ),
      OptionItemModel(
        title: LocaleKeys.help.tr(),
        icon: Icons.help_outline,
        onTap: () {
          context.pushNamed(RouteNames.helpScreen);
        },
      ),
      OptionItemModel(
        title: LocaleKeys.languages.tr(),
        icon: Icons.language_outlined,
        onTap: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: AppColors.thirdColor.withOpacity(0.7),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => ShowLanguagesBottomSheetBody(),
          );
        },
      ),
    ];

    return CustomBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: context.screenHeight * 0.01),
          CustomAppBar(
            title: LocaleKeys.settings.tr(),
          ),
          SizedBox(height: context.screenHeight * 0.05),
          SettingsList(
              accountOptions: accountOptions, moreOptions: moreOptions),
        ],
      ),
    );
  }
}
