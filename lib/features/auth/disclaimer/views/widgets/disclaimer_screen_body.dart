import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/auth/disclaimer/views/widgets/accept_button.dart';
import 'package:dive_connect/features/auth/disclaimer/views/widgets/disclaimer_header.dart';
import 'package:dive_connect/features/auth/disclaimer/views/widgets/disclaimer_text.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:flutter/material.dart';

class DisclaimerScreenBody extends StatelessWidget {
  const DisclaimerScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.04,
          vertical: SizeConfig.height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            DisclaimerHeader(),
            SizedBox(height: SizeConfig.height * 0.02),
            DisclaimerText(),
            SizedBox(height: SizeConfig.height * 0.04),
            AcceptButton(),
            SizedBox(height: SizeConfig.height * 0.02),
          ],
        ),
      ),
    );
  }
}

