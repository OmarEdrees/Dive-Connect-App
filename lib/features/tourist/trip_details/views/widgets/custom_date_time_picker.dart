import 'package:dive_connect/core/components/custom_text_form_field_title.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/trip_details/veiw_models/cubit/book_trip_cubit.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomDateTimePicker extends StatelessWidget {
  final BookTripCubit cubit;
  final String title;
  final String hintText;

  const CustomDateTimePicker({
    super.key,
    required this.cubit,
    required this.title,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextFormFieldTitle(title: title),
        GestureDetector(
          onTap: () async {
            final selectedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(Duration(days: 365)),
              builder: (context, child) {
                return Theme(
                  data: ThemeData.light().copyWith(
                    colorScheme: ColorScheme.light(
                      primary: Colors.white, // لون العنصر النشط (البوردر)
                      onPrimary: Colors.black, // النص داخل العنصر النشط
                      surface: AppColors.thirdColor, // خلفية شفافة
                      onSurface: Colors.white, // لون النصوص العادية
                    ),
                    dialogBackgroundColor: Colors.transparent,
                    // dialogTheme: DialogTheme(
                    //   shape: RoundedRectangleBorder(
                    //     borderRadius: BorderRadius.circular(100),
                    //     side: BorderSide(color: Colors.white, width: 2),
                    //   ),
                    // ),
                  ),
                  child: child!,
                );
              },
            );

            if (selectedDate != null) {
              final selectedTime = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
                builder: (context, child) {
                  return Theme(
                    data: ThemeData.light().copyWith(
                      colorScheme: ColorScheme.light(
                        primary: Colors.white, // لون العنصر النشط (البوردر)
                        onPrimary: Colors.black, // النص داخل العنصر النشط
                        surface: AppColors.thirdColor, // خلفية شفافة
                        onSurface: Colors.white, // لون النصوص العادية
                      ),
                      dialogBackgroundColor: Colors.transparent,
                      // dialogTheme: DialogTheme(
                      //   shape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(100),
                      //     side: BorderSide(color: Colors.white, width: 2),
                      //   ),
                      // ),
                    ),
                    child: child!,
                  );
                },
              );

              if (selectedTime != null) {
                final selectedDateTime = DateTime(
                  selectedDate.year,
                  selectedDate.month,
                  selectedDate.day,
                  selectedTime.hour,
                  selectedTime.minute,
                );
                cubit.setSelectedDateTime(selectedDateTime);
              }
            }
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.screenWidth * 0.03,
              vertical: context.screenHeight * 0.015,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(context.screenWidth * 0.02),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  cubit.selectedDateTime == null
                      ? hintText
                      : DateFormat('yyyy-MM-dd HH:mm')
                          .format(cubit.selectedDateTime!),
                  style: AppTextStyles.title16Grey,
                ),
                Icon(
                  Icons.calendar_today,
                  color: AppColors.thirdColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
