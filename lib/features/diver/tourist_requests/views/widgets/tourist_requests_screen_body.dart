import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/tourist_requests/cubit/get_tourists_requests_cubit.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_failure_message.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_tab_bar.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_tourist_request_list_view.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/loading_lottie.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TouristRequestsScreenBody extends StatelessWidget {
  const TouristRequestsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetTouristRequestsCubit(),
      child: BlocConsumer<GetTouristRequestsCubit, GetTouristRequestsState>(
        listener: (context, state) {
          if (state is UpdateRequestStatusSuccess) {
            showCustomDialog(
              title: LocaleKeys.success.tr(),
              description: LocaleKeys.diver_RequestUpdated.tr(),
              dialogType: DialogType.success,
            );
          }
          if (state is UpdateRequestStatusFailure) {
            showCustomDialog(
              title: LocaleKeys.failure.tr(),
              description: state.message,
              dialogType: DialogType.error,
            );
          }
        },
        builder: (context, state) {
          if (state is GetTouristRequestsLoading) {
            return LoadingLottie();
          }
          if (state is GetTouristRequestsFailure) {
            return CustomFailureMesage(
              errorMessage: state.message,
            );
          }
          var cubit = context.read<GetTouristRequestsCubit>();
          return DefaultTabController(
            length: 3,
            child: Column(
              children: [
                CustomTabBar(
                  tabs: [
                    LocaleKeys.status_waiting_for_diver.tr(),
                    LocaleKeys.status_processing.tr(),
                    LocaleKeys.status_completed.tr()
                  ],
                ),
                SizedBox(height: SizeConfig.height * 0.02),
                Expanded(
                  child: TabBarView(
                    children: [
                      CustomToruristRequestsListView(
                        requests: cubit.waitingrequests,
                      ),
                      CustomToruristRequestsListView(
                        requests: cubit.processingrequests,
                      ),
                      CustomToruristRequestsListView(
                        requests: cubit.completedrequests,
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
