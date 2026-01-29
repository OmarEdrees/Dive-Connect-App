import 'package:dive_connect/core/components/custom_circular_progress_indicator.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/forget_password/veiw_models/forget_password_cubit/forget_password_cubit.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgetPasseordForm extends StatelessWidget {
  const ForgetPasseordForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.forgetPasswordCubit;
    return Form(
      key: cubit.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.enter_email_check.tr(),
            style: AppTextStyles.title18White,
          ),
          CustomTextFormFieldWithTitle(
            title: LocaleKeys.email.tr(),
            controller: cubit.emailController,
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
            builder: (context, state) {
              return state is ForgetPasswordLoading
                  ? CustomCircularProgressIndicator()
                  : CustomElevatedButton(
                      name: LocaleKeys.send_email.tr(),
                      backgroundColor: AppColors.primaryColor,
                      textStyle: AppTextStyles.title20WhiteW500,
                      onPressed: () {
                        context.forgetPasswordCubit.forgetPasswordForEmail();
                      },
                    );
            },
          )
        ],
      ),
    );
  }
}
