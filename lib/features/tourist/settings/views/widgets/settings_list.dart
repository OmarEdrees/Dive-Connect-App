import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/profile/models/profile_option_model.dart';
import 'package:dive_connect/features/tourist/profile/views/widgets/profile_option_tile.dart';
import 'package:dive_connect/features/tourist/settings/views/widgets/more_settings_list_view.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SettingsList extends StatelessWidget {
  const SettingsList({
    super.key,
    required this.accountOptions,
    required this.moreOptions,
  });

  final List<OptionItemModel> accountOptions;
  final List<OptionItemModel> moreOptions;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.screenWidth * 0.03,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.account.tr(),
              style: AppTextStyles.title22WhiteW500,
            ),
            SizedBox(height: context.screenHeight * 0.015),
            ...List.generate(
              accountOptions.length,
              (index) => Column(
                children: [
                  OptionItemTile(
                    option: accountOptions[index],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.screenWidth * 0.35,
                    ),
                    child:
                        const Divider(color: Colors.white, thickness: 0.5),
                  ),
                ],
              ),
            ),
            SizedBox(height: context.screenHeight * 0.02),
            Text(
              LocaleKeys.more.tr(),
              style: AppTextStyles.title22WhiteW500,
            ),
            SizedBox(height: context.screenHeight * 0.02),
            MoreSettingsListView(moreOptions: moreOptions),
          ],
        ),
      ),
    );
  }
}
