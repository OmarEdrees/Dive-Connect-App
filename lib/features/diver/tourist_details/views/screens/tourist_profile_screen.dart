import 'package:dive_connect/features/diver/tourist_details/views/widgets/tourist_details_screen_body.dart';
import 'package:flutter/material.dart';

class TouristDetailsScreen extends StatelessWidget {
  const TouristDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      body: TouristDetailsScreenBody(touristId: args),
    );
  }
}
