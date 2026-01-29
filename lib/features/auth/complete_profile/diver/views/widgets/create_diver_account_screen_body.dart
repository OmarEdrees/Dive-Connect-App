import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_diver_stepper.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/view_model/create_diver_account_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateDiverAccountScreenBody extends StatelessWidget {
  const CreateDiverAccountScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.createAccountBackgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        bottom: false,
        maintainBottomViewPadding: false,
        child: BlocProvider(
          create: (context) => CreateDiverAccountCubit(),
          child: BlocConsumer<CreateDiverAccountCubit, CreateDiverAccountState>(
            listener: (context, state) {
              if (state is BackFromCompleteDiverProfile) {
                showCustomDialog(
                  title: "Note",
                  description: "Are you sure you want to back?",
                  dialogType: DialogType.question,
                  btnOkOnPress: () => context.pop(),
                );
              }
              if (state is CreateDiverAccountFailed) {
                showCustomDialog(
                  title: "Failure",
                  description: state.error,
                  dialogType: DialogType.error,
                );
              }
              if (state is CreateDiverAccountSuccess) {
                context.pushReplacementNamed(RouteNames.authScreen);
                showCustomDialog(
                  title: "Success",
                  description: "Account created successfully",
                  dialogType: DialogType.success,
                );
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: context.createDiverAccountCubit
                          .steps[context.createDiverAccountCubit.currentStep],
                    ),
                  ),
                  CustomDiverStepper(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
