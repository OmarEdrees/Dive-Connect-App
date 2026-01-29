import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/home_screen_header.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/home_screen_search_bar.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/home_screen_tab_view.dart';
import 'package:flutter/material.dart';

class TripsScreenBody extends StatelessWidget {
  const TripsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.03,
          vertical: SizeConfig.height * 0.01,
        ),
        child: Column(
          children: [
            HomeScreenHeader(),
            SizedBox(height: SizeConfig.height * 0.01),
            HomeScreenSearchBar(),
            SizedBox(height: SizeConfig.height * 0.01),
            HomeScreenTabView(),
            SizedBox(height: SizeConfig.height * 0.1),
          ],
        ),
      ),
    );
  }
}
