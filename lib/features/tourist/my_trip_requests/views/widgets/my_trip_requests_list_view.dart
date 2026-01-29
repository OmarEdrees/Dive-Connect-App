import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/tourist_requests/models/booking_trip_model.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/no_data_lottie.dart';
import 'package:dive_connect/features/tourist/my_trip_requests/views/widgets/my_trip_request_card.dart';
import 'package:flutter/material.dart';

class MyTripRequestsListView extends StatelessWidget {
  const MyTripRequestsListView({super.key, required this.requests});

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
              return MyTripRequestCard(trip: trip);
            },
          );
  }
}