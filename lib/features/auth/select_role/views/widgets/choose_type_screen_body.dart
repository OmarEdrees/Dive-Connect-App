import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/auth/select_role/views/widgets/select_user_type.dart';
import 'package:flutter/material.dart';

class SelectUserRoleBody extends StatelessWidget {
  const SelectUserRoleBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Image.asset(AppImages.homeBackgroundImage, width: context.screenWidth),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Image.asset(AppImages.waveImage, width: context.screenWidth),
        ),
        SelectUserType(),
      ],
    );
  }
}
