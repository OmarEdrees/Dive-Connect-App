import 'package:dive_connect/core/components/custom_circular_progress_indicator.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/otp/view_models/cubit/otp_cubit.dart';
import 'package:dive_connect/features/auth/otp/views/widgets/otp_input_field.dart';
import 'package:dive_connect/features/auth/otp/views/widgets/otp_success_icon.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpVerificationField extends StatelessWidget {
  const OtpVerificationField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OtpCubit, OtpState>(
      buildWhen: (previous, current) =>
          previous is OtpLoading || current is OtpLoading,
      builder: (context, state) {
        return state is OtpLoading
            ? const CustomCircularProgressIndicator()
            : Column(
                children: [
                  OtpInputField(),
                  SizedBox(height: SizeConfig.height * 0.025),
                  OtpSuccessIcon(),
                  if (state is OtpSuccess)
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.height * 0.01),
                      child: Text(
                        LocaleKeys.auth_VerificationSuccessful.tr(),
                        style: AppTextStyles.title14White600,
                        textAlign: TextAlign.center,
                      ),
                    ),
                ],
              );
      },
    );
  }
}
