import 'dart:developer';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/components/custom_elevated_button_with_icon.dart';
import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/models/diver_model.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:dive_connect/features/tourist/diver_details/views/widgets/diver_review_card.dart';
import 'package:dive_connect/features/tourist/diver_details/views/widgets/diver_stats_card.dart';
import 'package:dive_connect/features/tourist/diver_details/views/widgets/diver_summary_section.dart';
import 'package:dive_connect/features/tourist/diver_details/views/widgets/rating_summary_row.dart';
import 'package:dive_connect/features/tourist/diver_details/views/widgets/ratings_progress_section.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DiverDetailsScreen extends StatelessWidget {
  const DiverDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final diver = DiverModel.fromJson(args);
    return Scaffold(
      body: CustomBackground(
        enableSafeArea: false,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(
                bottom: context.screenHeight * 0.075,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    DiverHeaderWidget(
                      diver: diver,
                      onBackPressed: () => Navigator.pop(context),
                      onUploadPressed: () {},
                    ),
                    SizedBox(height: context.screenHeight * 0.025),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.screenWidth * 0.03,
                      ),
                      child: Column(
                        children: [
                          DiverNameRow(diver: diver),
                          SizedBox(height: context.screenHeight * 0.02),
                          // Verified Badge
                          VerifiedBadge(diver: diver),
                          SizedBox(height: context.screenHeight * 0.02),
                          // Personal Info Card
                          PersonalInfoCard(diver: diver),
                          SizedBox(height: context.screenHeight * 0.02),
                          // Experience Card
                          ExperienceCard(diver: diver),
                          SizedBox(height: context.screenHeight * 0.02),
                          // Certifications Card
                          CertificationsCard(diver: diver),
                          SizedBox(height: context.screenHeight * 0.02),
                          // Services Card
                          ServicesCard(diver: diver),
                          SizedBox(height: context.screenHeight * 0.02),
                          // Languages Card
                          LanguagesCard(diver: diver),
                          SizedBox(height: context.screenHeight * 0.02),
                          // Summary Section
                          DiverSummarySection(diver: diver, context: context),
                          SizedBox(height: context.screenHeight * 0.02),
                          // Ratings and Reviews
                          RatingSummaryRow(),
                          RatingsProgressSection(),
                          DiverReviewCard(),
                          SizedBox(height: context.screenHeight * 0.04),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: context.screenHeight * 0.02,
              right: context.screenWidth * 0.03,
              left: context.screenWidth * 0.03,
              child: CustomElevatedButtonWithIcon(
                name: LocaleKeys.button_chat_with_diver.tr(),
                backgroundColor: AppColors.secondryColor,
                enableBorder: true,
                icon: CupertinoIcons.chat_bubble_text_fill,
                height: context.screenHeight * 0.065,
                textStyle: AppTextStyles.title24WhiteW500,
                width: double.infinity,
                onPressed: () {
                  context.pushNamed(RouteNames.chatScreen,
                      arguments: UserChatModel(
                        id: getIt<CacheHelper>().getUserModel()!.id +
                            diver.userId,
                        diverId: diver.userId,
                        touristId: getIt<CacheHelper>().getUserModel()!.id,
                        messages: [],
                        customer: UserModel(
                            id: diver.userId,
                            name: diver.fullName,
                            email: "",
                            image: diver.profileImageUrl,
                            role: "tourist",
                            createdAt: diver.createdAt),
                      ).toJson());
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class DiverHeaderWidget extends StatelessWidget {
  final DiverModel diver;
  final VoidCallback onBackPressed;
  final VoidCallback onUploadPressed;
  const DiverHeaderWidget({
    super.key,
    required this.diver,
    required this.onBackPressed,
    required this.onUploadPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.screenHeight * 0.3,
      padding: EdgeInsets.only(
        top: context.screenHeight * 0.03,
      ),
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage(AppImages.diverPainterImage),
          fit: BoxFit.cover,
        ),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primaryColor,
            AppColors.secondryColor.withOpacity(0.8),
          ],
          stops: const [0.0, 1.0],
        ),
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              iconColor: Colors.white,
              onPressed: onBackPressed,
            ),
            CircleAvatar(
              radius: context.screenWidth * 0.2,
              backgroundImage: NetworkImage(diver.profileImageUrl),
              backgroundColor: Colors.white.withOpacity(0.2),
            ),
            CustomIconButton(
              icon: Icons.file_upload_outlined,
              iconColor: Colors.white,
              onPressed: onUploadPressed,
            ),
          ],
        ),
      ),
    );
  }
}

class DiverNameRow extends StatelessWidget {
  final DiverModel diver;
  const DiverNameRow({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            diver.fullName,
            style: AppTextStyles.title24WhiteExtraBold,
          ),
        ),
        SizedBox(width: context.screenWidth * 0.025),
        Container(
          padding: EdgeInsets.all(context.screenWidth * 0.007),
          decoration: BoxDecoration(
            color: AppColors.thirdColor,
            border: Border.all(color: Colors.white, width: 0.6),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.add,
            color: Colors.white,
            size: context.screenWidth * 0.05,
          ),
        ),
        SizedBox(width: context.screenWidth * 0.025),
        Text(
          LocaleKeys.add_review.tr(),
          style: AppTextStyles.title16White,
        )
      ],
    );
  }
}

class VerifiedBadge extends StatelessWidget {
  final DiverModel diver;
  const VerifiedBadge({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    if (!diver.verified) return const SizedBox.shrink();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.screenWidth * 0.03,
        vertical: context.screenHeight * 0.0075,
      ),
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(0.2),
        borderRadius: BorderRadius.circular(context.screenWidth * 0.05),
        border: Border.all(color: AppColors.accent, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified,
              color: AppColors.accent, size: context.screenWidth * 0.04),
          SizedBox(width: context.screenWidth * 0.01),
          Text(
            LocaleKeys.tourist_VerifiedDiver.tr(),
            style:
                AppTextStyles.title14White500.copyWith(color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}

class PersonalInfoCard extends StatelessWidget {
  final DiverModel diver;
  const PersonalInfoCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: LocaleKeys.tourist_PersonalInfo.tr(),
      icon: Icons.person,
      children: [
        _buildInfoRow(context, LocaleKeys.tourist_Phone.tr(), diver.phoneNumber,
            Icons.phone),
        _buildInfoRow(
            context,
            LocaleKeys.tourist_DateBirth.tr(),
            diver.dateOfBirth?.toLocal().toString().split(' ')[0] ?? 'N/A',
            Icons.cake),
        _buildInfoRow(context, LocaleKeys.tourist_Nationality.tr(),
            diver.nationality, Icons.flag),
      ],
    );
  }
}

class ExperienceCard extends StatelessWidget {
  final DiverModel diver;
  const ExperienceCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: LocaleKeys.tourist_Experience.tr(),
      icon: Icons.explore,
      children: [
        _buildInfoRow(context, LocaleKeys.tourist_YearsExperience.tr(),
            '${diver.divingExperienceYears} years', Icons.timer),
        _buildInfoRow(context, LocaleKeys.tourist_LoggedDives.tr(),
            diver.numberOfLoggedDives?.toString() ?? 'N/A', Icons.countertops),
        _buildInfoRow(context, LocaleKeys.tourist_DivingLocations.tr(),
            diver.divingLocations, Icons.location_on),
      ],
    );
  }
}

class CertificationsCard extends StatelessWidget {
  final DiverModel diver;
  const CertificationsCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: LocaleKeys.tourist_Certifications.tr(),
      icon: Icons.card_membership,
      children: [
        _buildInfoRow(context, LocaleKeys.tourist_CDWSCard.tr(),
            diver.cdwsCardNumber, Icons.credit_card),
        _buildInfoRow(
            context,
            LocaleKeys.tourist_ExpiryDate.tr(),
            diver.cdwsCardExpiryDate.toLocal().toString().split(' ')[0],
            Icons.date_range),
        if (diver.cdwsCardPhotoUrl.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: context.screenHeight * 0.01),
            child: GestureDetector(
              onTap: () {
                // Navigate to full image view
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Scaffold(
                      appBar: AppBar(title: Text(LocaleKeys.tourist_CDWS.tr())),
                      body:
                          Center(child: Image.network(diver.cdwsCardPhotoUrl)),
                    ),
                  ),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(context.screenWidth * 0.02),
                child: Image.network(
                  diver.cdwsCardPhotoUrl,
                  height: context.screenHeight * 0.125,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        _buildInfoRow(context, LocaleKeys.tourist_OtherCertifications.tr(),
            diver.certifications, Icons.list_alt),
      ],
    );
  }
}

class ServicesCard extends StatelessWidget {
  final DiverModel diver;
  const ServicesCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: LocaleKeys.tourist_Services.tr(),
      icon: Icons.build,
      children: [
        _buildInfoRow(
            context,
            LocaleKeys.tourist_ProvidesEquipment.tr(),
            diver.providesEquipment
                ? LocaleKeys.tourist_Yes.tr()
                : LocaleKeys.tourist_No.tr(),
            Icons.inventory_2),
        _buildInfoRow(
            context,
            LocaleKeys.tourist_AffiliatedDive.tr(),
            diver.affiliatedDiveCenter ?? LocaleKeys.tourist_Independent.tr(),
            Icons.business),
        _buildInfoRow(context, LocaleKeys.tourist_TripTypes.tr(),
            diver.tripTypes, Icons.directions_boat),
      ],
    );
  }
}

class LanguagesCard extends StatelessWidget {
  final DiverModel diver;
  const LanguagesCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: LocaleKeys.tourist_Languages.tr(),
      icon: Icons.language,
      children: [
        Wrap(
          spacing: context.screenWidth * 0.02,
          runSpacing: context.screenHeight * 0.005,
          children: diver.languages
              .map((lang) => Chip(
                    label: Text(lang, style: AppTextStyles.title12White500),
                    backgroundColor: AppColors.thirdColor.withOpacity(0.7),
                    side: BorderSide(color: Colors.white.withOpacity(0.5)),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

Widget _buildGlassCard(BuildContext context,
    {required String title,
    required IconData icon,
    required List<Widget> children}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(context.screenWidth * 0.04),
    decoration: BoxDecoration(
      color: AppColors.glassBg,
      borderRadius: BorderRadius.circular(context.screenWidth * 0.04),
      border: Border.all(color: AppColors.glassBorder, width: 1),
      boxShadow: [
        BoxShadow(
          color: AppColors.secondryColor.withOpacity(0.1),
          blurRadius: context.screenWidth * 0.025,
          offset: Offset(0, context.screenHeight * 0.01),
        ),
      ],
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.transparent,
          AppColors.primaryColor.withOpacity(0.05),
        ],
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon,
                color: Colors.white.withOpacity(0.8),
                size: context.screenWidth * 0.05),
            SizedBox(width: context.screenWidth * 0.02),
            Text(
              title,
              style: AppTextStyles.title18WhiteW500,
            ),
          ],
        ),
        Divider(color: Colors.white24, height: context.screenHeight * 0.025),
        ...children,
      ],
    ),
  );
}

Widget _buildInfoRow(
    BuildContext context, String label, String value, IconData icon) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: context.screenHeight * 0.005),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon,
            color: Colors.white.withOpacity(0.6),
            size: context.screenWidth * 0.04),
        SizedBox(width: context.screenWidth * 0.02),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: AppTextStyles.title14White500,
              children: [
                TextSpan(
                  text: '$label: ',
                  style: AppTextStyles.title14White500
                      .copyWith(fontWeight: FontWeight.w500),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// Update DiverStatsCard to use diver data if needed (placeholder for now, enhance with actual stats)
class DiverStatsCard extends StatelessWidget {
  const DiverStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: LocaleKeys.tourist_QuickStats.tr(),
      icon: Icons.analytics,
      children: [
        // Add dynamic stats here, e.g., response time, availability
        _buildInfoRow(context, LocaleKeys.tourist_Availability.tr(),
            LocaleKeys.tourist_HighSeason.tr(), Icons.schedule),
        _buildInfoRow(
            context, LocaleKeys.tourist_ResponseRate.tr(), '95%', Icons.speed),
      ],
    );
  }
}
