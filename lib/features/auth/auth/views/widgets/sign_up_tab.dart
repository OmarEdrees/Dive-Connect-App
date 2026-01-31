import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/auth/view_model/sign_up_cubit/sign_up_cubit.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/or_with_divider.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/social_media_auth.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpTab extends StatelessWidget {
  const SignUpTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(),
      child: BlocConsumer<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpSuccess) {
            context.pushReplacementNamed(state.route, arguments: state.userId);
            showCustomDialog(
                title: LocaleKeys.success.tr(),
                description: LocaleKeys.create_account_success.tr(),
                dialogType: DialogType.success);
          }
          if (state is SignUpFailure) {
            showCustomDialog(
                title: LocaleKeys.failure.tr(),
                description: state.errorMessage,
                dialogType: DialogType.success);
          }
          if (state is PasswordDontMatch) {
            showCustomDialog(
                title: LocaleKeys.failure.tr(),
                description: LocaleKeys.password_doesnt_match.tr(),
                dialogType: DialogType.success);
          }
        },
        builder: (context, state) {
          return Align(
            alignment: Alignment.bottomCenter,
            child: SingleChildScrollView(
              child: Form(
                key: context.signUpCubit.formKey,
                child: Column(
                  children: [
                    SizedBox(height: context.screenHeight * 0.04),
                    CustomTextFormFieldWithTitle(
                      title: LocaleKeys.user_name.tr(),
                      controller: context.signUpCubit.userNameController,
                    ),
                    CustomTextFormFieldWithTitle(
                      title: LocaleKeys.email.tr(),
                      controller: context.signUpCubit.emailController,
                    ),
                    CustomTextFormFieldWithTitle(
                      title: LocaleKeys.auth_PhoneNumber.tr(),
                      controller: context.signUpCubit.phoneController,
                    ),
                    CustomTextFormFieldWithTitle(
                      title: LocaleKeys.password.tr(),
                      isPassword: true,
                      controller: context.signUpCubit.passwordController,
                    ),
                    CustomTextFormFieldWithTitle(
                      title: LocaleKeys.confirm_password.tr(),
                      isPassword: true,
                      controller: context.signUpCubit.confirmPasswordController,
                    ),
                    SizedBox(height: context.screenHeight * 0.04),
                    state is SignUpLoading
                        ? Center(
                            child: CircularProgressIndicator(
                            color: Colors.white,
                          ))
                        : CustomElevatedButton(
                            name: LocaleKeys.sign_up,
                            textStyle: AppTextStyles.title20WhiteW500,
                            onPressed: () {
                              context.signUpCubit.signUp();
                            },
                          ),
                    SizedBox(height: context.screenHeight * 0.02),
                    OrWithDivider(),
                    SocialMediaAuth(
                      googleOnTap: () {
                        context.signUpCubit.googleSignIn();
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
