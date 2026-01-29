import 'package:dive_connect/features/diver/tourist_requests/views/widgets/tourist_requests_screen_body.dart';
import 'package:flutter/material.dart';

class TouristRequestsScreen extends StatelessWidget {
  const TouristRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TouristRequestsScreenBody(),
    );
  }
}