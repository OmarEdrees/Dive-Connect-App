import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_birth_date_picker.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_languages_spoken.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_pick_country_form_field.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_user_image.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/phone_number.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/step_title.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/view_model/create_diver_account_cubit.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateDiverAccountFristStep extends StatelessWidget {
  const CreateDiverAccountFristStep({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.createDiverAccountCubit;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: context.screenHeight * 0.005,
      children: [
        StepTitle(
          title: LocaleKeys.auth_PersonalInformation.tr(),
          onPressed: () => context.createDiverAccountCubit.previousStep(),
        ),
        Text(
          LocaleKeys.auth_EnterYourDetails.tr(),
          style: AppTextStyles.title16darkBlueColorW500,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.screenHeight * 0.015),
        BlocBuilder<CreateDiverAccountCubit, CreateDiverAccountState>(
          builder: (context, state) {
            return state is CreateDiverAccountLoadingPickImage
                ? CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  )
                : CustomUserImage(
                    imageFile: cubit.image,
                    onPressed: () {
                      context.createDiverAccountCubit
                          .pickImage(context: context);
                    },
                  );
          },
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.screenWidth * 0.02,
            vertical: context.screenHeight * 0.015,
          ),
          child: Column(
            spacing: context.screenHeight * 0.01,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextFormFieldWithTitle(
                title: LocaleKeys.auth_YourFullName.tr(),
                hintText: LocaleKeys.auth_TheName.tr(),
                controller: cubit.fullNameController,
              ),
              CustomPickCountryFormField(
                onChanged: (p0) {
                  cubit.nationalityController.text = p0.name!;
                },
              ),
              CustomDatePicker(
                onChanged: (p0) {
                  cubit.dateOfBirthController.text = p0.toString();
                },
              ),
              PhoneNumber(controller: cubit.phoneNumberController),
              CustomLanguagesSpoken(
                onSelectionChanged: (p0) {
                  cubit.languagesSpoken = p0;
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
