import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/components/custom_circular_progress_indicator.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/change_password/view_models/cubit/change_password_cubit.dart';
import 'package:dive_connect/features/auth/change_password/views/widgets/change_password_form.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordScreenBody extends StatelessWidget {
  const ChangePasswordScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: BlocListener<ChangePasswordCubit, ChangePasswordState>(
        listener: (context, state) {
          if (state is ChangePasswordSuccess) {
            context.pop();
            showCustomDialog(
              title: LocaleKeys.auth_Success.tr(),
              description: LocaleKeys.auth_PasswordChangedSuccessfully.tr(),
              dialogType: DialogType.success,
            );
          }
          if (state is ChangePasswordFailure) {
            showCustomDialog(
              title: LocaleKeys.auth_Failure.tr(),
              description: state.errorMessage,
              dialogType: DialogType.error,
            );
          }
          if (state is PasswordDontMatch) {
            showCustomDialog(
              title: LocaleKeys.auth_Warning.tr(),
              description: LocaleKeys.auth_PasswordsDo.tr(),
              dialogType: DialogType.warning,
            );
          }
        },
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.03,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChangePasswordForm(),
              SizedBox(height: SizeConfig.height * 0.05),
              BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
                buildWhen: (previous, current) =>
                    previous is ChangePasswordLoading ||
                    current is ChangePasswordLoading,
                builder: (context, state) {
                  return state is ChangePasswordLoading
                      ? CustomCircularProgressIndicator()
                      : CustomElevatedButton(
                          name: LocaleKeys.auth_ChangePassword.tr(),
                          backgroundColor: AppColors.primaryColor,
                          textStyle: AppTextStyles.title20WhiteW500,
                          hPadding: SizeConfig.height * 0.02,
                          onPressed: () => context
                              .read<ChangePasswordCubit>()
                              .changePassword(),
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
