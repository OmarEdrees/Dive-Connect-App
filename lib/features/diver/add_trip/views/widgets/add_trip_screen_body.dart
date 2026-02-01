import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/components/custom_circular_progress_indicator.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/add_trip/view_models/cubit/add_trip_cubit.dart';
import 'package:dive_connect/features/diver/add_trip/views/widgets/image_picker_section.dart';
import 'package:dive_connect/features/diver/add_trip/views/widgets/location_section.dart';
import 'package:dive_connect/features/diver/add_trip/views/widgets/section_header.dart';
import 'package:dive_connect/features/diver/add_trip/views/widgets/trip_details_section.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddTripScreenBody extends StatelessWidget {
  const AddTripScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<AddTripCubit>();
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.homeBackgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: BlocListener<AddTripCubit, AddTripState>(
        listener: (context, state) {
          if (state is AddTripSuccess) {
            context.pop();
            showCustomDialog(
              title: LocaleKeys.auth_Success.tr(),
              description: LocaleKeys.diver_TripAdded.tr(),
              dialogType: DialogType.success,
            );
          }
          if (state is AddTripFailure) {
            showCustomDialog(
              title: LocaleKeys.diver_Error.tr(),
              description: state.errorMessage,
              dialogType: DialogType.error,
            );
          }
          if (state is EnableLocation) {
            showCustomDialog(
              title: LocaleKeys.diver_Warning.tr(),
              description: LocaleKeys.diver_PleaseEnable.tr(),
              dialogType: DialogType.warning,
            );
          }
        },
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.width * 0.05,
                    vertical: SizeConfig.height * 0.02,
                  ),
                  child: Form(
                    key: cubit.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ImagePickerSection(
                          imagePath: cubit.file,
                          onTap: () {
                            cubit.pickTripImage();
                          },
                        ),
                        SizedBox(height: SizeConfig.height * 0.03),
                        SectionHeader(title: LocaleKeys.diver_TripDetails.tr()),
                        TripDetailsSection(
                          descriptionController: cubit.descriptionController,
                          nameController: cubit.tripNameController,
                          priceController: cubit.priceController,
                        ),
                        SizedBox(height: SizeConfig.height * 0.03),
                        SectionHeader(title: LocaleKeys.diver_Location.tr()),
                        LocationSection(
                          tripLocationController: cubit.tripLocationController,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.03,
                  vertical: SizeConfig.height * 0.02,
                ),
                child: BlocBuilder<AddTripCubit, AddTripState>(
                  builder: (context, state) {
                    return state is AddTripLoading
                        ? CustomCircularProgressIndicator()
                        : CustomElevatedButton(
                            name: LocaleKeys.diver_AddTrip.tr(),
                            textStyle: AppTextStyles.title22WhiteW500,
                            backgroundColor:
                                AppColors.primaryColor.withOpacity(0.7),
                            onPressed: () {
                              cubit.addTrip();
                            },
                          );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
