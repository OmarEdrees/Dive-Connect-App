import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/view_model/create_diver_account_cubit.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_diver_time_line_tile.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomDiverStepper extends StatelessWidget {
  const CustomDiverStepper({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.screenWidth * 0.04),
      child: SizedBox(
        height: context.screenHeight * 0.1,
        width: context.screenWidth,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomDiverTimeLineTile(
              title: "${LocaleKeys.auth_Step.tr()} 1",
              isDone: context.createDiverAccountCubit.currentStep >= 0,
            ),
            CustomDiverTimeLineTile(
              title: "${LocaleKeys.auth_Step.tr()} 2",
              isDone: context.createDiverAccountCubit.currentStep >= 1,
            ),
            CustomDiverTimeLineTile(
              title: "${LocaleKeys.auth_Step.tr()} 3",
              isDone: context.createDiverAccountCubit.currentStep >= 2,
            ),
            CustomDiverTimeLineTile(
              title: "${LocaleKeys.auth_Step.tr()} 4",
              isEnd: true,
              isDone: context.createDiverAccountCubit.currentStep >= 3,
            ),
            BlocBuilder<CreateDiverAccountCubit, CreateDiverAccountState>(
                builder: (context, state) {
              if (state is CreateDiverAccountLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                );
              }
              return Container(
                width: context.screenWidth * 0.13,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.secondryColor,
                ),
                child: Center(
                  child: CustomIconButton(
                      icon: Icons.arrow_forward_ios_rounded,
                      iconColor: Colors.white,
                      size: context.screenWidth * 0.08,
                      onPressed: () {
                        context.createDiverAccountCubit.nextStep();
                      }),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
