import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/veiw_models/create_tourist_account_cubit.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/custom_time_line_tile.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomTouristStepper extends StatelessWidget {
  const CustomTouristStepper({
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
            CustomTouristTimeLineTile(
              title: "${LocaleKeys.auth_Step} 1",
              isDone: context.createTouristAccountCubit.step >= 0,
            ),
            CustomTouristTimeLineTile(
              title: "${LocaleKeys.auth_Step} 2",
              isDone: context.createTouristAccountCubit.step >= 1,
            ),
            CustomTouristTimeLineTile(
              title: "${LocaleKeys.auth_Step} 3",
              isEnd: true,
              isDone: context.createTouristAccountCubit.step >= 2,
            ),
            BlocBuilder<CreateTouristAccountCubit, CreateTouristAccountState>(
              builder: (context, state) {
                if (state is CreateTouristAccountLoading) {
                  return CircularProgressIndicator(
                    color: AppColors.primaryColor,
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
                          context.createTouristAccountCubit.nextStep();
                        }),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
