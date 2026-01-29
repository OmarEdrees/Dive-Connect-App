import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:dive_connect/features/tourist/trip_details/views/widgets/trip_details_screen_body.dart';
import 'package:flutter/material.dart';

class TripDetailsScreen extends StatelessWidget {
  const TripDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    var tripModel = TripModel.fromJson(args);
    return Scaffold(
      body: TripDetailsScreenBody(tripModel: tripModel),
    );
  }
}

