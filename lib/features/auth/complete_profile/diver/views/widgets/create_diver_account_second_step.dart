import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';

import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_birth_date_picker.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_drop_down_button.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/custom_radio_button_with_title.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/step_title.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/upload_image.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/view_model/create_diver_account_cubit.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateDiverAccountSecondStep extends StatelessWidget {
  const CreateDiverAccountSecondStep({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateDiverAccountCubit, CreateDiverAccountState>(
      builder: (context, state) {
        var cubit = context.createDiverAccountCubit;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: context.screenHeight * 0.005,
          children: [
            StepTitle(
              title: LocaleKeys.auth_Verification.tr(),
              onPressed: () => cubit.previousStep(),
            ),
            Text(
              LocaleKeys.auth_EnterYourDetails.tr(),
              style: AppTextStyles.title16darkBlueColorW500,
              textAlign: TextAlign.center,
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
                    title: LocaleKeys.auth_CDWSDiving.tr(),
                    hintText: "0000000000",
                    controller: context
                        .createDiverAccountCubit.divingCardNumberController,
                  ),
                  CustomDatePicker(
                    title: LocaleKeys.auth_ExpirtyDate.tr(),
                    onChanged: (p0) {
                      cubit.dateOfExpiryController.text = p0.toString();
                    },
                  ),
                  state is CreateDiverAccountLoadingPickCertificate
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        )
                      : UploadImage(
                          title: LocaleKeys.auth_ValidCDWS.tr(),
                          onTap: () =>
                              cubit.pickCertification(context: context),
                          file: cubit.certificationImage,
                        ),
                  CustomDropDownButton(
                    title: LocaleKeys.auth_YearsOfDiving.tr(),
                    items: ["0", "1", "2", "3", "4", "5"],
                    value: cubit.yearOfDivingController.text.isEmpty
                        ? null
                        : cubit.yearOfDivingController.text,
                    onChanged: (p0) {
                      cubit.updateyearOfDiving(p0.toString());
                    },
                  ),
                  CustomRadioButtonWithTitle(
                    divingOptions: cubit.divingLocationsList,
                    selectedDivingType:
                        cubit.divingLocationController.text.isEmpty
                            ? null
                            : cubit.divingLocationController.text,
                    title: LocaleKeys.auth_DivingLocations.tr(),
                    onChanged: (p0) {
                      cubit.updateDivingLocation(p0.toString());
                    },
                  ),
                  CustomRadioButtonWithTitle(
                    divingOptions: context
                        .createDiverAccountCubit.divingCertificationsList,
                    selectedDivingType:
                        cubit.divingCertificationController.text.isEmpty
                            ? ""
                            : cubit.divingCertificationController.text,
                    title: LocaleKeys.auth_ProfessionalDiving.tr(),
                    onChanged: (p0) {
                      cubit.updateDivingCertification(p0.toString());
                    },
                  )
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
