import 'package:dive_connect/core/components/custom_elevated_button_with_icon.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/sos/view_models/cubit/sos_cubit.dart';
import 'package:dive_connect/features/tourist/sos/view_models/cubit/sos_state.dart';
import 'package:dive_connect/features/tourist/sos/views/widgets/sos_option_button.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SosScreenBody extends StatelessWidget {
  const SosScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.03,
          vertical: SizeConfig.height * 0.01,
        ),
        child: BlocProvider(
          create: (context) => SosCubit(),
          child: BlocBuilder<SosCubit, SosState>(
            builder: (context, state) {
              return Column(
                children: [
                  Center(
                    child: Text(
                      LocaleKeys.text_need_help.tr(),
                      style: AppTextStyles.title28WhiteExtraBold,
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.02),
                  Text(
                    LocaleKeys.text_emergency_request.tr(),
                    style: AppTextStyles.title18White,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: SizeConfig.height * 0.03),
                  Image.asset(AppImages.sosImage,
                      width: SizeConfig.width * 0.7),
                  SizedBox(height: SizeConfig.height * 0.03),
                  SosOptionButton(
                    image: AppImages.injuryImage,
                    text: LocaleKeys.option_injury.tr(),
                    isSelected:
                        state.selectedOption == LocaleKeys.option_injury.tr(),
                    onTap: () => context
                        .read<SosCubit>()
                        .selectOption(LocaleKeys.option_injury.tr()),
                  ),
                  SizedBox(height: SizeConfig.height * 0.01),
                  SosOptionButton(
                    image: AppImages.lostImage,
                    text: LocaleKeys.option_lost.tr(),
                    isSelected:
                        state.selectedOption == LocaleKeys.option_lost.tr(),
                    onTap: () => context
                        .read<SosCubit>()
                        .selectOption(LocaleKeys.option_lost.tr()),
                  ),
                  SizedBox(height: SizeConfig.height * 0.01),
                  SosOptionButton(
                    image: AppImages.feelingUnwellImage,
                    text: LocaleKeys.option_feel_unwell.tr(),
                    isSelected: state.selectedOption ==
                        LocaleKeys.option_feel_unwell.tr(),
                    onTap: () => context
                        .read<SosCubit>()
                        .selectOption(LocaleKeys.option_feel_unwell.tr()),
                  ),
                  SizedBox(height: SizeConfig.height * 0.03),
                  if (state.isSending) ...{
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.height * 0.01),
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    ),
                  } else ...{
                    CustomElevatedButtonWithIcon(
                      name: LocaleKeys.button_call_now.tr(),
                      icon: Icons.call,
                      backgroundColor: AppColors.secondryColor,
                      enableBorder: true,
                      height: SizeConfig.height * 0.065,
                      textStyle: AppTextStyles.title24WhiteW500,
                      width: SizeConfig.width * 0.9,
                      onPressed: state.isSending
                          ? null
                          : () =>
                              context.read<SosCubit>().sendSosNotification(),
                    ),
                  },
                  if (state.selectedOption == LocaleKeys.option_lost.tr() &&
                      state.imageUrl != null &&
                      !state.isSending) ...{
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.height * 0.01),
                      child: Image.network(
                        state.imageUrl!,
                        width: SizeConfig.width * 0.5,
                        height: SizeConfig.height * 0.2,
                        errorBuilder: (context, error, stackTrace) => Text(
                          LocaleKeys.text_failed_to_load_image.tr(),
                          style: AppTextStyles.title16White,
                        ),
                      ),
                    ),
                  }
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
