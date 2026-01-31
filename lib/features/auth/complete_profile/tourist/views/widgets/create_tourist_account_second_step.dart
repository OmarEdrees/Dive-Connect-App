import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/veiw_models/create_tourist_account_cubit.dart';

import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/custom_radio_button_with_title.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/step_title.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateTouristAccountSecondStep extends StatelessWidget {
  const CreateTouristAccountSecondStep({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.createTouristAccountCubit;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.screenHeight * 0.005,
      children: [
        StepTitle(
          title: LocaleKeys.auth_PersonalInformation.tr(),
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
          child:
              BlocBuilder<CreateTouristAccountCubit, CreateTouristAccountState>(
            builder: (context, state) {
              return Column(
                spacing: context.screenHeight * 0.01,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextFormFieldWithTitle(
                    title: LocaleKeys.auth_CurrentLocation.tr(),
                    hintText: LocaleKeys.auth_MarsaAllam.tr(),
                    enable: false,
                    controller: cubit.currentLocationController,
                  ),
                  CustomRadioButtonWithTitle(
                    divingOptions: cubit.divingPreferredList,
                    selectedDivingType: cubit.divingPreferred,
                    title: LocaleKeys.auth_TypeOfDivingPreferrd.tr(),
                    onChanged: (p0) {
                      cubit.updateTypeOfDivingPreferd(p0!);
                    },
                  ),
                  CustomRadioButtonWithTitle(
                    divingOptions: cubit.divingLevelList,
                    selectedDivingType: cubit.divingLevel,
                    title: LocaleKeys.auth_DivingLevel.tr(),
                    onChanged: (p0) {
                      cubit.updateDivingLevel(p0!);
                    },
                  ),
                  CustomRadioButtonWithTitle(
                    divingOptions: cubit.haveDivingCertificateList,
                    selectedDivingType: cubit.haveDivingCertificate,
                    title: LocaleKeys.auth_DoYouHave.tr(),
                    onChanged: (p0) {
                      cubit.updateHaveDivingCertificate(p0!);
                    },
                  )
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
