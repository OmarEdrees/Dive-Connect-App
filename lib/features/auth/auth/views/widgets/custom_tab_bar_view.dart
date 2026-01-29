import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/sign_in_tab.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/sign_up_tab.dart';
import 'package:flutter/material.dart';

class CustomTapBarView extends StatelessWidget {
  const CustomTapBarView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(
          left: context.screenWidth * 0.03,
          right: context.screenWidth * 0.03,
          bottom: context.screenWidth * 0.03,
        ),
        child: TabBarView(children: [
          SignInTab(),
          SignUpTab(),
        ]),
      ),
    );
  }
}