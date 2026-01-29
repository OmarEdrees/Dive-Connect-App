import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custon_title_with_view_all.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/dive_sessions_list_view.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/featured_divers_list_view.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PopularTabContent extends StatelessWidget {
  const PopularTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomTitleWithViewAll(
            title: LocaleKeys.featured_divers.tr(),
          ),
          FeaturedDiversListView(),
          SizedBox(height: context.screenHeight * 0.02),
          CustomTitleWithViewAll(title: LocaleKeys.upcoming_dive_sessions.tr()),
          SizedBox(height: context.screenHeight * 0.01),
          DiveSessionsListView(),
        ],
      ),
    );
  }
}
