import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/auth/change_password/view_models/cubit/change_password_cubit.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<ChangePasswordCubit>();
    return Form(
      key: cubit.formKey,
      child: Column(
        children: [
          CustomTextFormFieldWithTitle(
            title: LocaleKeys.auth_NewPassword.tr(),
            isPassword: true,
            controller: cubit.passwordController,
          ),
          SizedBox(height: SizeConfig.height * 0.005),
          CustomTextFormFieldWithTitle(
              title: LocaleKeys.auth_ConfirmNewPassword.tr(),
              isPassword: true,
              controller: cubit.confirmPasswordController),
        ],
      ),
    );
  }
}
