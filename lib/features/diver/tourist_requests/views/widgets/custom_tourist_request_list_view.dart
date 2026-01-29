import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/tourist_requests/models/booking_trip_model.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/no_data_lottie.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/trip_request_card.dart';
import 'package:flutter/material.dart';

class CustomToruristRequestsListView extends StatelessWidget {
  const CustomToruristRequestsListView({super.key, required this.requests});
  final List<TouristRequestModel> requests;
  @override
  Widget build(BuildContext context) {
    return requests.isEmpty
        ? NoDataLottie()
        : ListView.builder(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.03,
              vertical: SizeConfig.height * 0.01,
            ),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final trip = requests[index];
              return TripRequestCard(trip: trip);
            },
          );
  }
}
