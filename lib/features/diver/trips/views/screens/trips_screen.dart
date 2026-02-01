import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/add_trip/views/screens/add_trip_screen.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/loading_lottie.dart';
import 'package:dive_connect/features/diver/trips/view_models/cubit/trips_cubit.dart';
import 'package:dive_connect/features/diver/trips/models/trip_model.dart'; // أضف هذا الإمبورت لـ TripModel (حذفت الـ import المكرر)
import 'package:dive_connect/features/diver/trips/views/widgets/empty_lottie.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart'; // أضف هذا الـ package إذا لم يكن موجودًا للتقييم بالنجوم (pubspec.yaml: flutter_rating_bar: ^4.0.1)

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TripsCubit>(
      create: (context) => TripsCubit()..fetchTrips(),
      child: Scaffold(
        body: const TripsScreenBody(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddTripScreen()),
            );
          },
          backgroundColor: AppColors.secondryColor,
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class TripsScreenBody extends StatelessWidget {
  const TripsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.02,
      ),
      height: double.infinity,
      width: SizeConfig.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.homeBackgroundImage),
          fit: BoxFit.cover,
        ),
        // أضفت gradient overlay خفيف أسود من الأعلى لتحسين قراءة الـ header
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.4),
            Colors.transparent,
          ],
        ),
      ),
      child: SafeArea(
        child: BlocBuilder<TripsCubit, TripsState>(
          // افترضت أن الـ state اسمه TripsState، عدل حسب الكيوبيت بتاعك
          builder: (context, state) {
            if (state is TripsLoading) {
              return const LoadingLottie();
            } else if (state is TripsSuccess) {
              final trips = state.trips;
              if (trips.isEmpty) {
                return const EmptyLottie(); // غيرت للإنجليزي داخل الـ widget إذا لزم، بس افترض إنه يتعامل مع الرسالة
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header محسن: مع icon، عنوان، وعدد الرحلات
                  _buildHeader(trips.length),
                  SizedBox(height: SizeConfig.height * 0.025),
                  Expanded(
                    child: ListView.builder(
                      itemCount: trips.length,
                      itemBuilder: (context, index) {
                        final trip = trips[index];
                        return TripCard(trip: trip); // كارد مخصص لكل رحلة
                      },
                    ),
                  ),
                ],
              );
            } else {
              return Center(
                child: Text(
                  LocaleKeys.diver_ErrorLoadingTrips.tr(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: SizeConfig.width * 0.045,
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildHeader(int tripCount) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.width * 0.04),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3), // خلفية شفافة للـ header
        borderRadius: BorderRadius.circular(SizeConfig.width * 0.05),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: SizeConfig.width * 0.025,
            offset: Offset(0, SizeConfig.height * 0.0125),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon للغطس عشان الفخامة
          Container(
            padding: EdgeInsets.all(SizeConfig.width * 0.02),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.directions_boat, // أو Icons.scuba_diving لو عايز
              color: Colors.white,
              size: SizeConfig.width * 0.07,
            ),
          ),
          SizedBox(width: SizeConfig.width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.diver_MyDiveTrips.tr(), // غيرت للإنجليزي
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 2,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                ),
                Text(
                  '$tripCount ${LocaleKeys.diver_tripsAvailable.tr()}', // عدد الرحلات بالإنجليزي
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    shadows: const [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 1,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // أضفت زر بحث بسيط للتحسين (اختياري، ممكن تشيله)
          IconButton(
            onPressed: () {
              // هنا ممكن تضيف search functionality
            },
            icon: Icon(
              Icons.search,
              color: Colors.white,
              size: SizeConfig.width * 0.06,
            ),
          ),
        ],
      ),
    );
  }
}

class TripCard extends StatelessWidget {
  final TripModel trip;

  const TripCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: SizeConfig.height * 0.02),
      decoration: BoxDecoration(
        color: Colors.white
            .withOpacity(0.15), // زدت الشفافية شوية للاندماج مع الخلفية
        borderRadius: BorderRadius.circular(
            SizeConfig.width * 0.05), // زدت الـ radius لفخامة أكتر
        border: Border.all(color: Colors.white.withOpacity(0.2)), // إطار خفيف
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3), // زدت الظل شوية
            blurRadius: SizeConfig.width * 0.0375,
            offset: Offset(0, SizeConfig.height * 0.02),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SizeConfig.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة الرحلة
            Stack(
              children: [
                Image.network(
                  trip.imageUrl,
                  height: SizeConfig.height * 0.275, // زدت الارتفاع شوية للصورة
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: SizeConfig.height * 0.275,
                    color: Colors.grey[800],
                    child: const Icon(Icons.image_not_supported,
                        color: Colors.white, size: 50),
                  ),
                ),
                // overlay للتقييم في أعلى اليمين
                Positioned(
                  top: SizeConfig.height * 0.015,
                  right: SizeConfig.height * 0.015,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.width * 0.025,
                        vertical: SizeConfig.height * 0.0075),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.8),
                      borderRadius:
                          BorderRadius.circular(SizeConfig.width * 0.04),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RatingBarIndicator(
                          rating: trip.averageRating,
                          itemBuilder: (context, _) => Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: SizeConfig.width * 0.035,
                          ),
                          itemCount: 5,
                          itemSize: SizeConfig.width * 0.035,
                        ),
                        SizedBox(width: SizeConfig.width * 0.015),
                        Text(
                          '${trip.averageRating.toStringAsFixed(1)}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: SizeConfig.width * 0.035,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // أضفت overlay خفيف على الصورة لتحسين القراءة
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // تفاصيل الرحلة
            Padding(
              padding:
                  EdgeInsets.all(SizeConfig.width * 0.045), // زدت الـ padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    trip.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: SizeConfig.width * 0.055, // زدت الحجم شوية
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          offset: Offset(1, 1),
                          blurRadius: 3,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.0075),
                  Text(
                    trip.tripLocation,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: SizeConfig.width * 0.0375,
                      fontWeight: FontWeight.w500, // أضفت وزن للخط
                      shadows: const [
                        Shadow(
                          offset: Offset(1, 1),
                          blurRadius: 1,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.0125),
                  Text(
                    trip.description.length > 100
                        ? '${trip.description.substring(0, 100)}...'
                        : trip.description,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: SizeConfig.width * 0.035,
                      height: 1.4,
                      shadows: const [
                        Shadow(
                          offset: Offset(1, 1),
                          blurRadius: 1,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${trip.price.toStringAsFixed(0)} EGP', // بقى إنجليزي بالفعل
                        style: TextStyle(
                          color: Colors.amber,
                          fontSize: SizeConfig.width * 0.05, // زدت الحجم
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(1, 1),
                              blurRadius: 2,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                      if (trip.distance != null)
                        Text(
                          '${trip.distance!.toStringAsFixed(1)} km', // غيرت لـ "km" بالإنجليزي
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: SizeConfig.width * 0.0375,
                            fontWeight: FontWeight.w500,
                            shadows: const [
                              Shadow(
                                offset: Offset(1, 1),
                                blurRadius: 1,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.015),
                  // أضفت زر "View Details" للتحسين (اختياري)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        context.pushNamed(
                          RouteNames.tripDetaisScreen,
                          arguments: trip.toJson(),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(SizeConfig.width * 0.03),
                        ),
                        padding: EdgeInsets.symmetric(
                            vertical: SizeConfig.height * 0.015),
                      ),
                      child: Text(
                        LocaleKeys.diver_ViewDetails.tr(),
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: SizeConfig.width * 0.04,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
