import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/select_role/views/widgets/select_type.dart';
import 'package:dive_connect/features/auth/select_role/veiw_models/user_data_cubit.dart';
import 'package:dive_connect/features/splash/views/widgets/next_button.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectUserType extends StatelessWidget {
  const SelectUserType({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.screenWidth * 0.05),
        child: BlocProvider(
          create: (context) => UserRoleCubit(),
          child: BlocConsumer<UserRoleCubit, UserRoleState>(
            listener: (context, state) {
              if (state is UserRoleSelected) {
                context.pushNamed(RouteNames.authScreen);
              }
              if (state is NoUserSelected) {
                showCustomDialog(
                    title: LocaleKeys.auth_Note.tr(),
                    description: LocaleKeys.auth_PleaseSelect.tr(),
                    dialogType: DialogType.warning);
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  SizedBox(height: context.screenHeight * 0.01),
                  Center(
                    child: Text(
                      LocaleKeys.auth_WelcomeAgain.tr(),
                      style: AppTextStyles.title24WhiteW500,
                    ),
                  ),
                  Spacer(),
                  Text(
                    LocaleKeys.underwater_journey.tr(),
                    style: AppTextStyles.title16BlackColorW500,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: context.screenHeight * 0.02),
                    child: Text(
                      LocaleKeys.are_you.tr(),
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title24WhiteW500,
                    ),
                  ),
                  SelectType(
                    image: AppImages.diverImage,
                    isSelected: state is SelectUserDiver,
                    onTap: () {
                      context.userData.selectUserRole(index: 1);
                    },
                  ),
                  SelectType(
                    image: AppImages.touristImage,
                    isSelected: state is SelectUserTourist,
                    onTap: () {
                      context.userData.selectUserRole(index: 2);
                    },
                  ),
                  Text(
                    LocaleKeys.ready_to_dive.tr(),
                    style: AppTextStyles.title16BlackColorW500,
                  ),
                  Spacer(),
                  NextButton(onPressed: () {
                    context.userData.onNext();
                  }),
                  Spacer(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
