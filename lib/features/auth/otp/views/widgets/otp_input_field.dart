import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/otp/view_models/cubit/otp_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpInputField extends StatelessWidget {
  const OtpInputField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      length: 8,
      obscureText: false,
      keyboardType: TextInputType.number,
      animationType: AnimationType.fade,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(16),
        fieldHeight: SizeConfig.height * 0.065,
        fieldWidth: SizeConfig.width * 0.1,
        activeFillColor: Colors.white12,
        activeColor: Colors.white30,
        inactiveColor: Colors.white24,
        inactiveFillColor: Colors.white12,
        selectedFillColor: Colors.white24,
        selectedColor: Colors.white60,
        borderWidth: 2,
      ),
      animationDuration: const Duration(milliseconds: 300),
      enableActiveFill: true,
      cursorColor: Colors.white,
      textStyle: AppTextStyles.title18WhiteBold,
      onCompleted: (v) {
        context.read<OtpCubit>().verifyOtp(otp: v);
      },
      beforeTextPaste: (text) {
        return true;
      },
    );
  }
}

