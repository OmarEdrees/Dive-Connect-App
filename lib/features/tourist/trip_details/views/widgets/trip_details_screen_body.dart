import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/trip_details/veiw_models/cubit/book_trip_cubit.dart';
import 'package:dive_connect/features/tourist/trip_details/views/widgets/book_now.dart';
import 'package:dive_connect/features/tourist/trip_details/views/widgets/reviews_list.dart';
import 'package:dive_connect/features/tourist/trip_details/views/widgets/trip_details.dart';
import 'package:dive_connect/features/tourist/trip_details/views/widgets/trip_reviews.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripDetailsScreenBody extends StatelessWidget {
  const TripDetailsScreenBody({
    super.key,
    required this.tripModel,
  });

  final TripModel tripModel;

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: BlocProvider(
        create: (context) => BookTripCubit(tripId: tripModel.id),
        child: Stack(
          children: [
            CustomScrollView(
              slivers: [
                TripDetails(tripModel: tripModel),
                TripReviews(
                  tripId: tripModel.id,
                ),
                ReviewsList(),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: context.screenHeight * 0.1,
                  ),
                ),
              ],
            ),
            getIt<CacheHelper>().getUserModel()!.role == "diver"
                ? SizedBox()
                : BookNow(
                    tripId: tripModel.id,
                  ),
          ],
        ),
      ),
    );
  }
}
