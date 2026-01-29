import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/veiw_models/create_tourist_account_cubit.dart';

import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/custom_radio_button_with_title.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/step_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateTouristAccountThirdStep extends StatelessWidget {
  const CreateTouristAccountThirdStep({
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
          title: " Safety Information (Optional)",
          onPressed: () => cubit.previousStep(),
        ),
        Text(
          "Enter your details to showcase your diving expertise and connect with more clients. 🤿",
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
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: context.screenHeight * 0.01,
                children: [
                  CustomTextFormFieldWithTitle(
                    title:
                        "Any health conditions the diver should be aware of? (e.g., Asthma, Heart Issues...)",
                    hintText: "tell us",
                    controller: cubit.healthConditionsController,
                  ),
                  CustomRadioButtonWithTitle(
                    divingOptions:
                        cubit.preferredContactList,
                    selectedDivingType:
                        cubit.preferredContact,
                    title: "Preferred Contact Method",
                    onChanged: (p0) {
                      cubit.updatePreferdContactMEthod(p0!);
                    },
                  ),
                  CustomRadioButtonWithTitle(
                    divingOptions: context
                        .createTouristAccountCubit.haveDivingInsuranceList,
                    selectedDivingType:
                        cubit.haveDivingInsurance,
                    title: "Do you have diving insurance?",
                    onChanged: (p0) {
                      cubit.updateHaveDivingInsurance(p0!);
                    },
                  ),
                ],
              );
            },
          ),
        )
      ],
    );
  }
}
