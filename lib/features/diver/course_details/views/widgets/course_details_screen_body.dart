import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/select_role/views/widgets/custom_app_bar.dart';
import 'package:dive_connect/features/diver/course_details/views/widgets/content_tab.dart';
import 'package:dive_connect/features/diver/course_details/views/widgets/over_view_tab.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_tab_bar.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CourseDetailsScreenBody extends StatelessWidget {
  const CourseDetailsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Container(
        width: SizeConfig.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.backgroundImage),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.02,
              vertical: SizeConfig.height * 0.02,
            ),
            child: Column(
              children: [
                CustomAppBar(
                  title: LocaleKeys.diver_DiveCourses.tr(),
                ),
                SizedBox(height: SizeConfig.height * 0.02),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3JBA4e_7bJZXQVV--m965nN2HqSWAtgEZaQ&s",
                    width: SizeConfig.width,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.02),
                Text(LocaleKeys.diver_DiveCourses.tr(),
                    style: AppTextStyles.title22WhiteBold),
                SizedBox(height: SizeConfig.height * 0.01),
                CustomTabBar(tabs: [
                  LocaleKeys.diver_Overview.tr(),
                  LocaleKeys.diver_Content.tr()
                ]),
                SizedBox(height: SizeConfig.height * 0.03),
                Expanded(
                  child: TabBarView(
                    children: [
                      OverViewTab(),
                      ContentTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
