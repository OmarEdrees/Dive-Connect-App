import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/forget_password/views/widgets/custom_gradient_body.dart';
import 'package:dive_connect/features/auth/otp/view_models/cubit/otp_cubit.dart';
import 'package:dive_connect/features/auth/otp/views/widgets/otp_verification_field.dart';
import 'package:dive_connect/features/auth/otp/views/widgets/didnot_receive_code.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

class OtpScreenBody extends StatelessWidget {
  const OtpScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<OtpCubit, OtpState>(
      listener: (context, state) {
        if (state is OtpSuccess) {
          context.pushReplacementNamed(RouteNames.changePasswordScreen);
          showCustomDialog(
            title: 'Success',
            description: 'Otp verified successfully',
            dialogType: DialogType.success,
          );
        }
        if (state is OtpFailure) {
          showCustomDialog(
            title: 'Failure',
            description: state.message,
            dialogType: DialogType.error,
          );
        }
        if (state is ResendOtpSuccess) {
          showCustomDialog(
            title: 'Success',
            description: 'Check your email',
            dialogType: DialogType.success,
          );
        }
        if (state is ResendOtpFailure) {
          showCustomDialog(
            title: 'Failure',
            description: state.message,
            dialogType: DialogType.error,
          );
        }
      },
      child: CustomGradientBody(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.03,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppImages.logo,
                height: SizeConfig.height * 0.15,
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              Text(
                'Enter verification code',
                style: AppTextStyles.title24WhiteW700,
              ),
              SizedBox(height: SizeConfig.height * 0.015),
              Text(
                '8-digit code sent to your email',
                style: AppTextStyles.title14White70,
              ),
              SizedBox(height: SizeConfig.height * 0.01),
              DidnotReceiveCode(),
              SizedBox(height: SizeConfig.height * 0.04),
              OtpVerificationField(),
            ],
          ),
        ),
      ),
    );
  }
}
