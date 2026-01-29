import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/components/custom_elevated_button_with_icon.dart';
import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/custom_drop_down_form_field.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_failure_message.dart';
import 'package:dive_connect/features/tourist/trip_details/veiw_models/cubit/book_trip_cubit.dart';
import 'package:dive_connect/features/tourist/trip_details/views/widgets/custom_date_time_picker.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookNow extends StatelessWidget {
  const BookNow({
    super.key,
    required this.tripId,
  });
  final String tripId;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: context.screenHeight * 0.02,
      right: context.screenWidth * 0.03,
      left: context.screenWidth * 0.03,
      child: BlocConsumer<BookTripCubit, BookTripState>(
        listener: (context, state) {
          if (state is BookTripSuccess) {
            context.pop();
            showCustomDialog(
              title: LocaleKeys.dialog_success.tr(),
              description: LocaleKeys.dialog_trip_booked_successfully.tr(),
              dialogType: DialogType.success,
            );
          }
          if (state is BookTripFailure) {
            context.pop();
            showCustomDialog(
              title: LocaleKeys.dialog_failure.tr(),
              description: state.message,
              dialogType: DialogType.error,
            );
          }
          if (state is SelectDateTime) {
            context.pop();
            showCustomDialog(
              title: LocaleKeys.dialog_warning.tr(),
              description: LocaleKeys.dialog_select_date_time.tr(),
              dialogType: DialogType.warning,
            );
          }
          if (state is SelectDiver) {
            context.pop();
            showCustomDialog(
              title: LocaleKeys.dialog_warning.tr(),
              description: LocaleKeys.dialog_select_diver.tr(),
              dialogType: DialogType.warning,
            );
          }
        },
        builder: (context, state) {
          return CustomElevatedButtonWithIcon(
            name: LocaleKeys.button_book_now.tr(),
            backgroundColor: AppColors.secondryColor,
            enableBorder: true,
            height: context.screenHeight * 0.068,
            textStyle: AppTextStyles.title24WhiteW500,
            width: double.infinity,
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) {
                  return BlocProvider.value(
                    value: context.read<BookTripCubit>(),
                    child: BlocConsumer<BookTripCubit, BookTripState>(
                      listener: (context, state) {
                        if (state is SelectDiver) {
                          context.pop();
                          showCustomDialog(
                            title: LocaleKeys.dialog_warning.tr(),
                            description: LocaleKeys.dialog_select_diver.tr(),
                            dialogType: DialogType.warning,
                          );
                        }
                      },
                      builder: (context, state) {
                        var cubit = context.read<BookTripCubit>();
                        if (state is GetDiversFailure) {
                          return CustomFailureMesage(
                              errorMessage: state.message);
                        }

                        return SingleChildScrollView(
                          padding: EdgeInsets.only(
                            bottom: MediaQuery.of(context).viewInsets.bottom,
                          ),
                          child: Container(
                            width: context.screenWidth,
                            decoration: BoxDecoration(
                              color: AppColors.thirdColor.withOpacity(0.8),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(
                                  context.screenWidth * 0.05,
                                ),
                                topRight: Radius.circular(
                                  context.screenWidth * 0.05,
                                ),
                              ),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: context.screenWidth * 0.03,
                              vertical: context.screenHeight * 0.02,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  LocaleKeys.text_choose_diver_for_trip.tr(),
                                  style: AppTextStyles.title20WhiteW500,
                                ),
                                SizedBox(height: context.screenHeight * 0.02),
                                CustomDropDownButtonFormField(
                                  title: LocaleKeys.dropdown_choose_diver.tr(),
                                  userRoles: cubit.divers,
                                  controller: cubit.diverIdController,
                                  hintText: LocaleKeys.dropdown_choose_diver.tr(),
                                ),
                                SizedBox(height: context.screenHeight * 0.01),
                                CustomTextFormFieldWithTitle(
                                  controller: cubit.notesController,
                                  title: LocaleKeys.text_notes_optional.tr(),
                                  hintText: LocaleKeys.hint_notes_optional.tr(),
                                ),
                                SizedBox(height: context.screenHeight * 0.01),
                                CustomDateTimePicker(
                                  cubit: cubit,
                                  title: LocaleKeys.text_select_date_time.tr(),
                                  hintText: LocaleKeys.hint_select_date_time.tr(),
                                ),
                                SizedBox(height: context.screenHeight * 0.04),
                                state is BookTripLoading
                                    ? Center(
                                        child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ))
                                    : CustomElevatedButton(
                                        name: LocaleKeys.button_confirm.tr(),
                                        backgroundColor: AppColors.thirdColor
                                            .withOpacity(0.5),
                                        forgroundColor: Colors.white,
                                        textStyle:
                                            AppTextStyles.title20WhiteW500,
                                        onPressed: () {
                                          cubit.bookTrip(tripId: tripId);
                                        },
                                      ),
                                SizedBox(height: context.screenHeight * 0.02),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}