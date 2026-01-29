import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/placeholder_tab_content.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/popular_tab_content.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class HomeScreenTabView extends StatelessWidget {
  const HomeScreenTabView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Expanded(
        child: Column(
          children: [
            TabBar(
              dividerHeight: 0,
              indicatorColor: Colors.white,
              labelStyle: AppTextStyles.title18WhiteW500,
              indicatorAnimation: TabIndicatorAnimation.elastic,
              unselectedLabelStyle: AppTextStyles.title14White400,
              tabs: [
                Tab(
                  text: LocaleKeys.popular.tr(),
                ),
                Tab(
                  text: LocaleKeys.top_rated.tr(),
                ),
                Tab(
                  text: LocaleKeys.nearby.tr(),
                ),
              ],
            ),
            SizedBox(height: context.screenHeight * 0.02),
            Expanded(
              child: TabBarView(
                children: [
                  PopularTabContent(),
                  PlaceholderTabContent(
                    tabName: LocaleKeys.top_rated.tr(),
                  ),
                  PlaceholderTabContent(
                    tabName: LocaleKeys.nearby.tr(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
