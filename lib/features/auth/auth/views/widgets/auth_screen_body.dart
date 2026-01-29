import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/custom_tab_bar.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/custom_tab_bar_view.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/sign_in_app_bar.dart';
import 'package:flutter/material.dart';

class AuthScreenBody extends StatelessWidget {
  const AuthScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.screenWidth,
      height: context.screenHeight,
      child: Stack(
        children: [
          Image.asset(
            AppImages.backgroundImage,
            width: context.screenWidth,
            height: context.screenHeight,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  SignInAppBar(),
                  CustomTabBar(),
                  CustomTapBarView(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}