import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/components/custom_text_button.dart';
import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/trip_details/veiw_models/cubit/book_trip_cubit.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class TripReviews extends StatelessWidget {
  const TripReviews({
    super.key,
    required this.tripId,
  });
  final String tripId;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.screenWidth * 0.03,
        ),
        child: Row(
          children: [
            Icon(
              Icons.star,
              color: Colors.amber,
            ),
            BlocBuilder<BookTripCubit, BookTripState>(
              builder: (context, state) {
                return Text(
                  "4.5  .  ${context.read<BookTripCubit>().reviews.length} ${LocaleKeys.text_reviews.tr()}",
                  style: AppTextStyles.title18WhiteBold,
                );
              },
            ),
            Spacer(),
            CustomTextButton(
              title: LocaleKeys.add_review.tr(),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) {
                    var cubit = context.read<BookTripCubit>();
                    return BlocProvider.value(
                      value: context.read<BookTripCubit>(),
                      child: BlocConsumer<BookTripCubit, BookTripState>(
                        listener: (context, state) {
                          if (state is AddReviewSuccess) {
                            context.pop();
                            showCustomDialog(
                              title: LocaleKeys.success.tr(),
                              description: LocaleKeys
                                  .tourist_ReviewAdedSuccessfully
                                  .tr(),
                              dialogType: DialogType.success,
                            );
                          }

                          if (state is AddReviewFailure) {
                            context.pop();
                            showCustomDialog(
                              title: LocaleKeys.failure.tr(),
                              description: state.message,
                              dialogType: DialogType.error,
                            );
                          }
                          if (state is ShowReviewDialog) {
                            context.pop();
                            showCustomDialog(
                              title: LocaleKeys.failure.tr(),
                              description: state.message,
                              dialogType: DialogType.error,
                            );
                          }
                        },
                        builder: (context, state) {
                          return SingleChildScrollView(
                            padding: EdgeInsets.only(
                              bottom: MediaQuery.of(context).viewInsets.bottom,
                            ),
                            child: Container(
                              width: context.screenWidth,
                              padding: EdgeInsets.symmetric(
                                horizontal: context.screenWidth * 0.04,
                                vertical: context.screenHeight * 0.03,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.thirdColor.withOpacity(0.8),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(32),
                                  topRight: Radius.circular(32),
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    LocaleKeys.add_review.tr(),
                                    style: AppTextStyles.title20WhiteW500,
                                  ),
                                  SizedBox(height: context.screenHeight * 0.02),
                                  RatingBar.builder(
                                    allowHalfRating: true,
                                    itemBuilder: (context, index) => Icon(
                                      Icons.star_rate_rounded,
                                      color: AppColors.primaryColor,
                                    ),
                                    initialRating: cubit.rating,
                                    glow: true,
                                    unratedColor: AppColors.lightGreyColor,
                                    onRatingUpdate: (rating) {
                                      cubit.rating = rating;
                                    },
                                  ),
                                  SizedBox(height: context.screenHeight * 0.02),
                                  CustomTextFormFieldWithTitle(
                                    title: "${LocaleKeys.write_review.tr()}...",
                                    controller: cubit.reviewController,
                                  ),
                                  SizedBox(height: context.screenHeight * 0.04),
                                  state is AddReviewLoading
                                      ? Center(
                                          child: CircularProgressIndicator(
                                          color: Colors.white,
                                        ))
                                      : CustomElevatedButton(
                                          name: LocaleKeys.submit.tr(),
                                          backgroundColor: AppColors.thirdColor
                                              .withOpacity(0.5),
                                          forgroundColor: Colors.white,
                                          textStyle:
                                              AppTextStyles.title20WhiteW500,
                                          onPressed: () {
                                            cubit.addReview(tripId: tripId);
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
              style: AppTextStyles.title16White,
            ),
          ],
        ),
      ),
    );
  }
}
