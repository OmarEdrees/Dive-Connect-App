import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/sos_requests/models/sos_request_model.dart';
import 'package:dive_connect/features/diver/sos_requests/views/widgets/sos_request_card.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/no_data_lottie.dart';
import 'package:flutter/material.dart';

class SosRequestsListView extends StatelessWidget {
  const SosRequestsListView({super.key, required this.sosRequests});
  final List<SosRequestModel> sosRequests;
  @override
  Widget build(BuildContext context) {
    return sosRequests.isEmpty
        ? NoDataLottie()
        : ListView.builder(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.03,
              vertical: SizeConfig.height * 0.01,
            ),
            itemCount: sosRequests.length,
            itemBuilder: (context, index) {
              final sosRequestModel = sosRequests[index];
              return SosRequestCard(sosRequestModel: sosRequestModel);
            },
          );
  }
}
