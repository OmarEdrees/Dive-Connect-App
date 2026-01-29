import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/auth/forget_password/veiw_models/forget_password_cubit/forget_password_cubit.dart';
import 'package:dive_connect/features/auth/forget_password/views/widgets/forget_password_form.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SendResetPasswordToEmail extends StatelessWidget {
  const SendResetPasswordToEmail({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgetPasswordCubit(),
      child: BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
        listener: (context, state) {
          if (state is ForgetPasswordSuccess) {
            context.pushReplacementNamed(RouteNames.otpScreen,arguments: state.email);
            showCustomDialog(
                title: LocaleKeys.success.tr(),
                description: LocaleKeys.check_email.tr(),
                dialogType: DialogType.success);
          }
          if (state is ForgetPasswordFailure) {
            showCustomDialog(
                title: LocaleKeys.failure.tr(),
                description: state.errorMessage,
                dialogType: DialogType.error);
          }
        },
        child: ForgetPasseordForm(),
      ),
    );
  }
}

