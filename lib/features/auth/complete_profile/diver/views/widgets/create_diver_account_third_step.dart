import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_drop_down_button.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/custom_radio_button_with_title.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/step_title.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/view_model/create_diver_account_cubit.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateDiverAccountThirdStep extends StatelessWidget {
  const CreateDiverAccountThirdStep({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateDiverAccountCubit, CreateDiverAccountState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: context.screenHeight * 0.005,
          children: [
            StepTitle(
              title: LocaleKeys.auth_Skills.tr(),
              onPressed: () => context.createDiverAccountCubit.previousStep(),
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
                  BlocBuilder<CreateDiverAccountCubit, CreateDiverAccountState>(
                builder: (context, state) {
                  return SizedBox(
                    width: double.infinity,
                    child: Column(
                      spacing: context.screenHeight * 0.01,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomDropDownButton(
                          title: LocaleKeys.auth_NumberOfLogged.tr(),
                          items: ["0", "1", "2", "3", "4", "5", "other"],
                          value: context.createDiverAccountCubit
                                  .numberOfLoggedDivesController.text.isEmpty
                              ? null
                              : context.createDiverAccountCubit
                                  .numberOfLoggedDivesController.text,
                          onChanged: (p0) {
                            context.createDiverAccountCubit
                                .updateNumberOfLoggedDives(p0.toString());
                          },
                        ),
                        CustomRadioButtonWithTitle(
                          divingOptions:
                              context.createDiverAccountCubit.tripOfferedList,
                          selectedDivingType: context.createDiverAccountCubit
                                  .typeOfTripsController.text.isEmpty
                              ? ""
                              : context.createDiverAccountCubit
                                  .typeOfTripsController.text,
                          title: LocaleKeys.auth_TypesOfTrips.tr(),
                          onChanged: (p0) {
                            context.createDiverAccountCubit
                                .updateTypeOfTrips(p0.toString());
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
