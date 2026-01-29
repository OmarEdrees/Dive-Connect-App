import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_decoration_background.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_failure_message.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_tab_bar.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/loading_lottie.dart';
import 'package:dive_connect/features/tourist/my_trip_requests/view_models/cubit/get_my_trip_requests_cubit.dart';
import 'package:dive_connect/features/tourist/my_trip_requests/views/widgets/my_trip_requests_list_view.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyTripRequestsScreenBody extends StatelessWidget {
  const MyTripRequestsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomDecorationBackground(
        child: BlocProvider(
      create: (context) => GetMyTripRequestsCubit()..fetchMyTripRequests(),
      child: BlocBuilder<GetMyTripRequestsCubit, GetMyTripRequestsState>(
        builder: (context, state) {
          if (state is GetMyTripRequestsLoading) {
            return LoadingLottie();
          }
          if (state is GetMyTripRequestsFailure) {
            return CustomFailureMesage(
              errorMessage: state.message,
            );
          }
          var cubit = context.read<GetMyTripRequestsCubit>();
          return DefaultTabController(
            length: 5,
            child: Column(
              children: [
                CustomTabBar(
                  tabs:  [
                   LocaleKeys.status_pending.tr(),
                    LocaleKeys.status_waiting_for_diver.tr(),
                    LocaleKeys.status_processing.tr(),
                    LocaleKeys.status_completed,
                    LocaleKeys.status_rejected
                  ],
                ),
                SizedBox(height: SizeConfig.height * 0.02),
                Expanded(
                  child: TabBarView(
                    children: [
                      MyTripRequestsListView(
                        requests: cubit.pendingRequests,
                      ),
                      MyTripRequestsListView(
                        requests: cubit.waitingRequests,
                      ),
                      MyTripRequestsListView(
                        requests: cubit.processingRequests,
                      ),
                      MyTripRequestsListView(
                        requests: cubit.completedRequests,
                      ),
                      MyTripRequestsListView(
                        requests: cubit.rejectedRequests,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ));
  }
}
