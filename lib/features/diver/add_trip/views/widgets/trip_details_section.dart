import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/add_trip/views/widgets/trip_text_form_field.dart';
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
                label: 'Trip Name',
                icon: Icons.title,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a trip name' : null,
              ),
              SizedBox(height: SizeConfig.height * 0.02),
              TripTextFormField(
                controller: descriptionController,
                label: 'Description',
                icon: Icons.description,
                maxLines: 3,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a description' : null,
              ),
              SizedBox(height: SizeConfig.height * 0.02),
              TripTextFormField(
                controller: priceController,
                label: 'Price (USD)',
                icon: Icons.attach_money,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter a price';
                  if (double.tryParse(value) == null) return 'Invalid price';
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
