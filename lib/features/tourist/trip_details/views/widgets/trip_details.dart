import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/components/custom_text_button.dart';
import 'package:dive_connect/core/components/translate_text.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/assets/svgs/app_svgs.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:dive_connect/features/tourist/trip_details/views/widgets/trip_details_info_row.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TripDetails extends StatelessWidget {
  const TripDetails({
    super.key,
    required this.tripModel,
  });

  final TripModel tripModel;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Image.network(
            tripModel.imageUrl,
            width: context.screenWidth,
            height: context.screenHeight * 0.3,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.screenWidth * 0.03,
              vertical: context.screenHeight * 0.015,
            ),
            child: Column(
              children: [
                TranslateTextWidget(
                  text: tripModel.name,
                  style: AppTextStyles.title24WhiteExtraBold,
                ),
                SizedBox(height: context.screenHeight * 0.015),
                TranslateTextWidget(
                  text: tripModel.description,
                  style: AppTextStyles.title18White,
                ),
                Divider(),
                SizedBox(height: context.screenHeight * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${LocaleKeys.dive_site_location.tr()} ",
                      style: AppTextStyles.title20WhiteColorW700,
                    ),
                    CustomTextButton(
                      title: LocaleKeys.open_in_map.tr(),
                      style: AppTextStyles.title16White,
                      onPressed: () {
                        context.pushNamed(RouteNames.mapScreen, arguments: {
                          "tripLat": tripModel.tripLat,
                          "tripLng": tripModel.tripLng,
                        });
                      },
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(
                    top: context.screenHeight * 0.02,
                    bottom: context.screenHeight * 0.02,
                    left: context.screenWidth * 0.04,
                    right: context.screenWidth * 0.04,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: context.screenWidth * 0.02,
                    vertical: context.screenHeight * 0.01,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.thirdColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white, width: 0.6),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        AppImages.mapImage,
                        width: double.infinity,
                        height: context.screenHeight * 0.08,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(height: context.screenHeight * 0.01),
                      TripDetailsInfoRow(
                        imagePath: AppSvgs.dives,
                        title: LocaleKeys.elphinstone_reef.tr(),
                      ),
                      SizedBox(height: context.screenHeight * 0.01),
                      TripDetailsInfoRow(
                        imagePath: AppSvgs.sites,
                        title:
                            "${LocaleKeys.tourist_TripLocation.tr()} : ${tripModel.tripLocation}",
                      ),
                    ],
                  ),
                ),
                Divider(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
