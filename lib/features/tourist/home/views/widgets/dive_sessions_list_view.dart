import 'package:dive_connect/features/tourist/home/view_models/trips_cubit/trips_cubit.dart';
import 'package:dive_connect/features/tourist/home/view_models/trips_cubit/trips_state.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/dive_session_card_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/dive_session_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiveSessionsListView extends StatelessWidget {
  const DiveSessionsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TripsCubit(),
      child: BlocBuilder<TripsCubit, TripsState>(
        builder: (context, state) {
          bool isLoading = state.loading;
          final trips = state.trips; 
          return Skeletonizer(
            enabled: isLoading,
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: isLoading ? 5 : trips.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: isLoading
                      ? null
                      : () => context.pushNamed(
                            RouteNames.tripDetaisScreen,
                            arguments: trips[index].toJson(),
                          ),
                  child: isLoading
                      ? const DiveSessionCardSkeleton()
                      : DiveSessionCard(
                          tripModel: trips[index],
                        ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
