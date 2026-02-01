import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:dive_connect/features/diver/tourist_requests/models/booking_trip_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyTripRequestCard extends StatelessWidget {
  final TouristRequestModel trip;

  const MyTripRequestCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.only(bottom: context.screenHeight * 0.02),
      color: AppColors.thirdColor.withOpacity(0.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.screenWidth * 0.04,
          vertical: context.screenHeight * 0.01,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
                radius: context.screenWidth * 0.1,
                backgroundImage: NetworkImage(trip.user!.image)),
            SizedBox(height: SizeConfig.height * 0.01),
            Text(trip.user!.name, style: AppTextStyles.title20WhiteW500),
            SizedBox(height: SizeConfig.height * 0.01),
            Text(
              '${LocaleKeys.tourist_Scheduled.tr()}: ${DateFormat('dd MMM yyyy, hh:mm a').format(trip.scheduledDate)}',
              style: AppTextStyles.title14White300,
            ),
            if (trip.notes != null && trip.notes!.isNotEmpty) ...[
              SizedBox(height: SizeConfig.height * 0.01),
              Text(
                '${LocaleKeys.tourist_Notes.tr()}: ${trip.notes}',
                style: AppTextStyles.title14White400,
              ),
            ],
            SizedBox(height: SizeConfig.height * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // CustomIconButton(
                //     icon: CupertinoIcons.person,
                //     iconColor: Colors.white,
                //     onPressed: () {
                //       context.pushNamed(RouteNames.diverDetailsScreen,
                //           arguments: trip.diverId);
                //     }),
                CustomIconButton(
                  icon: Icons.scuba_diving_outlined,
                  iconColor: Colors.white,
                  onPressed: () {
                    context.pushNamed(RouteNames.tripDetaisScreen,
                        arguments: trip.trip!.toJson());
                  },
                ),
                CustomIconButton(
                    icon: CupertinoIcons.chat_bubble,
                    iconColor: Colors.white,
                    onPressed: () {
                      context.pushNamed(RouteNames.chatScreen,
                          arguments: UserChatModel(
                            id: trip.touristId + trip.diverId!,
                            diverId: trip.diverId!,
                            touristId: trip.touristId,
                            messages: [],
                            customer: trip.user!,
                          ).toJson());
                    }),
              ],
            )
          ],
        ),
      ),
    );
  }
}
