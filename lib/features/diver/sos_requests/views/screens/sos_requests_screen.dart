import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/sos_requests/view_models/cubit/get_sos_requests_cubit.dart';
import 'package:dive_connect/features/diver/sos_requests/views/widgets/sos_requests_list_view.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_tab_bar.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SosRequestsScreen extends StatelessWidget {
  const SosRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SosRequestsScreenBody(),
    );
  }
}

class SosRequestsScreenBody extends StatelessWidget {
  const SosRequestsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            CustomTabBar(tabs: [
              LocaleKeys.status_pending.tr(),
              LocaleKeys.status_waiting_for_diver.tr(),
              LocaleKeys.status_completed,
            ]),
            SizedBox(height: SizeConfig.height * 0.02),
            BlocProvider(
              create: (context) => GetSosRequestsCubit(),
              child: BlocBuilder<GetSosRequestsCubit, GetSosRequestsState>(
                builder: (context, state) {
                  var cubit = context.read<GetSosRequestsCubit>();
                  return Expanded(
                    child: TabBarView(children: [
                      SosRequestsListView(
                        sosRequests: cubit.pendingSosRequests,
                      ),
                      SosRequestsListView(
                        sosRequests: cubit.waitingSosRequests,
                      ),
                      SosRequestsListView(
                        sosRequests: cubit.completedSosRequests,
                      ),
                    ]),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
