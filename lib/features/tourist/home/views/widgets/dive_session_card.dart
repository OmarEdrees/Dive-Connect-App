import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/components/translate_text.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DiveSessionCard extends StatelessWidget {
  const DiveSessionCard({super.key, required this.tripModel});
  final TripModel tripModel;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      color: AppColors.thirdColor,
      child: Row(
        children: [
          Image.network(
            tripModel.imageUrl,
            height: SizeConfig.height * 0.16,
            width: SizeConfig.width * 0.35,
            fit: BoxFit.cover,
          ),
          SizedBox(width: SizeConfig.width * 0.02),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.02,
                vertical: context.screenHeight * 0.01,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TranslateTextWidget(
                    text: tripModel.name,
                    style: AppTextStyles.title18WhiteBold,
                  ),
                  SizedBox(height: SizeConfig.height * 0.01),
                  Text(
                    "${tripModel.distance?.toStringAsFixed(2)} km",
                    maxLines: 2,
                    style: AppTextStyles.title15White70.copyWith(height: 1),
                  ),
                  SizedBox(height: SizeConfig.height * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomElevatedButton(
                        enableBorder: true,
                        name: LocaleKeys.book_now.tr(),
                        hPadding: 0,
                        textStyle: AppTextStyles.title16White500,
                        wPadding: SizeConfig.width * 0.05,
                        backgroundColor: AppColors.secondryColor,
                        onPressed: () {
                          context.pushNamed(
                            RouteNames.tripDetaisScreen,
                            arguments: tripModel.toJson(),
                          );
                        },
                      ),
                      const Icon(Icons.location_on_outlined,
                          color: Colors.white),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
