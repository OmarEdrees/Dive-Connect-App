import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/widgets/custom_stepper.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/veiw_models/create_tourist_account_cubit.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateTouristAccountScreenBody extends StatelessWidget {
  const CreateTouristAccountScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as String;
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
          create: (context) => CreateTouristAccountCubit(userId: args),
          child: BlocConsumer<CreateTouristAccountCubit,
              CreateTouristAccountState>(
            listener: (context, state) {
              if (state is BackFromCompleteTouristProfile) {
                showCustomDialog(
                  title: LocaleKeys.auth_Note.tr(),
                  description: LocaleKeys.auth_AreYouSure.tr(),
                  dialogType: DialogType.question,
                  btnOkOnPress: () => context.pop(),
                );
              }
              if (state is CreateTouristAccountFailed) {
                showCustomDialog(
                  title: LocaleKeys.auth_Failure.tr(),
                  description: state.error,
                  dialogType: DialogType.error,
                );
              }
              if (state is CreateTouristAccountSuccess) {
                context.pushReplacementNamed(RouteNames.authScreen);
                showCustomDialog(
                  title: LocaleKeys.auth_Success.tr(),
                  description: LocaleKeys.auth_AccountCreated.tr(),
                  dialogType: DialogType.success,
                );
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: context.createTouristAccountCubit
                          .steps[context.createTouristAccountCubit.step],
                    ),
                  ),
                  CustomTouristStepper(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
