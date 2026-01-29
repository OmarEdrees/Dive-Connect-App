import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/tourist_details/models/tourist_profile_model.dart';
import 'package:dive_connect/features/diver/tourist_details/views/widgets/info_row.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TouristDivingDetails extends StatelessWidget {
  const TouristDivingDetails({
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
              icon: Icons.scuba_diving,
              title: LocaleKeys.diving_level.tr(),
              value: tourist.divingLevel ?? LocaleKeys.not_specified.tr(),
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.waves,
              title: LocaleKeys.preferred_diving_type.tr(),
              value:
                  tourist.divingTypePreferred ?? LocaleKeys.not_specified.tr(),
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.health_and_safety,
              title: LocaleKeys.health_conditions.tr(),
              value: tourist.healthConditions ?? LocaleKeys.none.tr(),
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.verified,
              title: LocaleKeys.diving_certificate.tr(),
              value: tourist.hasDivingCertificate
                  ? LocaleKeys.yes.tr()
                  : LocaleKeys.no.tr(),
              color: tourist.hasDivingCertificate
                  ? Colors.greenAccent
                  : Colors.redAccent,
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.insert_chart_outlined_rounded,
              title: LocaleKeys.diving_insurance.tr(),
              value: tourist.hasDivingInsurance
                  ? LocaleKeys.yes.tr()
                  : LocaleKeys.no.tr(),
              color: tourist.hasDivingInsurance
                  ? Colors.greenAccent
                  : Colors.redAccent,
            ),
          ],
        ),
      ),
    );
  }
}
