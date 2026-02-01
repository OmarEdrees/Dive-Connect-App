import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/add_trip/views/widgets/trip_text_form_field.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TripDetailsSection extends StatelessWidget {
  const TripDetailsSection({
    super.key,
    required this.nameController,
    required this.descriptionController,
    required this.priceController,
  });

  final TextEditingController nameController;
  final TextEditingController descriptionController;
  final TextEditingController priceController;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.02),
      child: Card(
        elevation: 6,
        color: AppColors.thirdColor.withOpacity(0.8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(SizeConfig.width * 0.04),
          child: Column(
            children: [
              TripTextFormField(
                controller: nameController,
                label: LocaleKeys.diver_TripName.tr(),
                icon: Icons.title,
                validator: (value) =>
                    value!.isEmpty ? LocaleKeys.diver_PleaseEnter.tr() : null,
              ),
              SizedBox(height: SizeConfig.height * 0.02),
              TripTextFormField(
                controller: descriptionController,
                label: LocaleKeys.diver_Description.tr(),
                icon: Icons.description,
                maxLines: 3,
                validator: (value) => value!.isEmpty
                    ? LocaleKeys.diver_PleaseDescription.tr()
                    : null,
              ),
              SizedBox(height: SizeConfig.height * 0.02),
              TripTextFormField(
                controller: priceController,
                label: '${LocaleKeys.diver_Price.tr()} (USD)',
                icon: Icons.attach_money,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return LocaleKeys.diver_enterPrice.tr();
                  if (double.tryParse(value) == null)
                    return LocaleKeys.diver_InvalidPrice.tr();
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
