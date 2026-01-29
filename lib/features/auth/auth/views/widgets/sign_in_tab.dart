import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/components/custom_text_button.dart';
import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/auth/view_model/sign_in_cubit/sign_in_cubit.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/or_with_divider.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/social_media_auth.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInTab extends StatelessWidget {
  const SignInTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(),
      child: BlocConsumer<SignInCubit, SignInState>(
        listener: (context, state) {
          if (state is SignInSuccess) {
            context.pushNamedAndRemoveUntil(state.route);
            showCustomDialog(
                title: LocaleKeys.success.tr(),
                description: LocaleKeys.login_successfully.tr(),
                dialogType: DialogType.success);
          }
          if (state is SignInFailure) {
            showCustomDialog(
                title: LocaleKeys.failure.tr(),
                description: state.errorMessage,
                dialogType: DialogType.error);
          }
          if (state is CompleteProfile) {
            showCustomDialog(
                title: LocaleKeys.failure.tr(),
                description: state.message,
                btnOkOnPress: () {
                  getIt<CacheHelper>().getUserModel()!.role == "diver"
                      ? context.pushNamed(RouteNames.createDiverAccountScreen)
                      : context.pushNamed(RouteNames.createTouristAccountScreen);
                },
                dialogType: DialogType.warning);
          }
        },
        builder: (context, state) {
          return Align(
            alignment: Alignment.bottomCenter,
            child: SingleChildScrollView(
              child: Form(
                key: context.signInCubit.formKey,
                child: Column(
                  children: [
                    CustomTextFormFieldWithTitle(
                      title: LocaleKeys.email.tr(),
                      controller: context.signInCubit.emailController,
                    ),
                    CustomTextFormFieldWithTitle(
                      title: LocaleKeys.password.tr(),
                      controller: context.signInCubit.passwordController,
                      isPassword: true,
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomTextButton(
                          title: LocaleKeys.forget_password.tr(),
                          onPressed: () {
                            Navigator.pushNamed(
                                context, RouteNames.forgetPasswodScreen);
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: context.screenHeight * 0.02),
                    state is SignInLoading
                        ? Center(
                            child: CircularProgressIndicator(
                            color: Colors.white,
                          ))
                        : CustomElevatedButton(
                            name: LocaleKeys.log_in.tr(),
                            textStyle: AppTextStyles.title20WhiteW500,
                            onPressed: () {
                              context.signInCubit.signIn();
                            },
                          ),
                    SizedBox(height: context.screenHeight * 0.02),
                    OrWithDivider(),
                    SocialMediaAuth(
                      googleOnTap: () {},
                    ),
                    SizedBox(height: context.screenHeight * 0.02),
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
