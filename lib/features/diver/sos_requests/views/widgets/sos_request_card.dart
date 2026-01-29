import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/components/translate_text.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/sos_requests/models/sos_request_model.dart';
import 'package:dive_connect/features/diver/sos_requests/view_models/cubit/get_sos_requests_cubit.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/change_trip_status_button.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SosRequestCard extends StatelessWidget {
  const SosRequestCard({super.key, required this.sosRequestModel});
  final SosRequestModel sosRequestModel;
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                    radius: context.screenWidth * 0.1,
                    backgroundImage: NetworkImage(sosRequestModel.user!.image)),
                if (sosRequestModel.status == "Pending")
                  ChangeTripStatusButton(
                    onTap: () {
                      context.read<GetSosRequestsCubit>().updateRequestStatus(
                          sosRequestModel.id,
                          "Waiting",
                          sosRequestModel.user!.tokens!);
                    },
                    actionTitle: LocaleKeys.start.tr(),
                    icon: Icons.play_circle_outline,
                  ),
                if (sosRequestModel.status == "Waiting" &&
                    sosRequestModel.diverId ==
                        getIt<SupabaseClient>().auth.currentUser!.id)
                  ChangeTripStatusButton(
                    onTap: () {
                      context.read<GetSosRequestsCubit>().updateRequestStatus(
                          sosRequestModel.id,
                          "Completed",
                          sosRequestModel.user!.tokens!);
                    },
                    actionTitle: LocaleKeys.end.tr(),
                    icon: Icons.done_outline,
                  )
              ],
            ),
            SizedBox(height: SizeConfig.height * 0.01),
            TranslateTextWidget(
                text: sosRequestModel.user!.name,
                style: AppTextStyles.title20WhiteW500),
            // Text(
            //   '${LocaleKeys.scheduled.tr()}: ${DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.parse(sosRequestModel.createdAt!))}',
            //   style: AppTextStyles.title14White300,
            // ),
            SizedBox(height: SizeConfig.height * 0.01),
            Text("${LocaleKeys.location_on_map.tr()}: ",
                style: AppTextStyles.title14White400),
            TranslateTextWidget(
              text: sosRequestModel.location,
              maxLines: 3,
              style: AppTextStyles.title14White400,
            ),
            SizedBox(height: SizeConfig.height * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomIconButton(
                    icon: CupertinoIcons.person,
                    iconColor: Colors.white,
                    onPressed: () {
                      context.pushNamed(RouteNames.touristDetailsScreen,
                          arguments: sosRequestModel.user!.id);
                    }),
                CustomIconButton(
                    icon: CupertinoIcons.chat_bubble,
                    iconColor: Colors.white,
                    onPressed: () {
                      context.pushNamed(RouteNames.chatScreen,
                          arguments: UserChatModel(
                            id: sosRequestModel.user!.id +
                                getIt<CacheHelper>().getUserModel()!.id,
                            diverId: getIt<CacheHelper>().getUserModel()!.id,
                            touristId: sosRequestModel.user!.id,
                            messages: [],
                            customer: sosRequestModel.user!,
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
