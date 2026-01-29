import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/tourist_details/models/tourist_profile_model.dart';
import 'package:dive_connect/features/diver/tourist_details/views/widgets/info_row.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TouristPersonalDetails extends StatelessWidget {
  const TouristPersonalDetails({
    super.key,
    required this.tourist,
  });

  final TouristModel tourist;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.2),
            Colors.white.withOpacity(0.1)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.05,
          vertical: SizeConfig.height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InfoRow(
              icon: Icons.phone,
              title:LocaleKeys.phone_number.tr(),
              value: tourist.phoneNumber,
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.message,
              title:LocaleKeys.preferred_contact_method.tr(),
              value: tourist.preferredContactMethod,
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.location_on,
              title:LocaleKeys.current_location.tr(),
              value: tourist.currentLocation,
            ),
            if (tourist.languages != null && tourist.languages!.isNotEmpty) ...[
              const Divider(color: Colors.white54),
              InfoRow(
                icon: Icons.language,
                title: LocaleKeys.languages.tr(),
                value: tourist.languages!.join(", "),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
