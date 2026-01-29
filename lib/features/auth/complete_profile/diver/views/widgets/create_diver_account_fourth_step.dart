import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/custom_radio_button_with_title.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/step_title.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/view_model/create_diver_account_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateDiverAccountFourthStep extends StatelessWidget {
  const CreateDiverAccountFourthStep({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateDiverAccountCubit, CreateDiverAccountState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: context.screenHeight * 0.005,
          children: [
            StepTitle(
              title: "Optional Additional Details",
              onPressed: () => context.createDiverAccountCubit.previousStep(),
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
              child: Column(
                spacing: context.screenHeight * 0.01,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextFormFieldWithTitle(
                    title:
                        "Write a short summary about your diving experience and certifications",
                    hintText:
                        " Diver with experience in guiding underwater adventures. Skilled in safety procedures, and................",
                    controller:
                        context.createDiverAccountCubit.shortSummaryController,
                  ),
                  CustomTextFormFieldWithTitle(
                    title: "Affiliated Dive Center",
                    hintText: "the name ",
                    controller: context
                        .createDiverAccountCubit.diveCenterNameController,
                  ),
                  CustomRadioButtonWithTitle(
                    title: "Ability to Provide Diving Equipment",
                    divingOptions:
                        context.createDiverAccountCubit.divingEquipmentList,
                    selectedDivingType: context.createDiverAccountCubit
                            .haveDiveEquipmentController.text.isEmpty
                        ? null
                        : context.createDiverAccountCubit
                            .haveDiveEquipmentController.text,
                    onChanged: (value) => context.createDiverAccountCubit
                        .haveDiveEquipment(value.toString()),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
