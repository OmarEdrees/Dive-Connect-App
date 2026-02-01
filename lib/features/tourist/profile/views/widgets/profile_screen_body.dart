import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/trips/views/screens/trips_screen.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/profile/models/profile_option_model.dart';
import 'package:dive_connect/features/tourist/profile/views/widgets/profile_option_tile.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreenBody extends StatelessWidget {
  const ProfileScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final List<OptionItemModel> options = [
      OptionItemModel(
        title: LocaleKeys.personal_details.tr(), //'Personal Details',
        icon: Icons.person_2_outlined,
        onTap: () {},
      ),
      OptionItemModel(
        title: LocaleKeys.tourist_MyTrips.tr(),
        icon: Icons.scuba_diving_rounded,
        onTap: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (_) => const TripsScreen()));
        },
      ),
      OptionItemModel(
        title: LocaleKeys.address.tr(),
        icon: Icons.location_on_outlined,
        onTap: () {
          context.pushNamed(RouteNames.ourLocationScreen);
        },
      ),
      OptionItemModel(
        title: LocaleKeys.payment_method.tr(),
        icon: Icons.payment,
        onTap: () {
          context.pushNamed(RouteNames.paymentMethodsScreen);
        },
      ),
      OptionItemModel(
        title: LocaleKeys.settings.tr(),
        icon: Icons.settings,
        onTap: () {
          context.pushNamed(RouteNames.settingsScreen);
        },
      ),
      OptionItemModel(
        title: LocaleKeys.log_out.tr(),
        icon: Icons.logout,
        onTap: () async {
          await getIt<SupabaseClient>().auth.signOut();
          await getIt<CacheHelper>().removeData(key: 'user');
          context.pushNamedAndRemoveUntil(RouteNames.SelectUserRole);
        },
      ),
    ];
    return CustomBackground(
      child: Column(
        children: [
          SizedBox(height: context.screenHeight * 0.01),
          Center(
            child: Text(LocaleKeys.profile.tr(),
                style: AppTextStyles.title24WhiteW500),
          ),
          SizedBox(height: context.screenHeight * 0.015),
          CircleAvatar(
            backgroundImage:
                NetworkImage(getIt<CacheHelper>().getUserModel()!.image),
            radius: context.screenWidth * 0.15,
          ),
          SizedBox(height: context.screenHeight * 0.03),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(
                bottom: context.screenHeight * 0.12,
              ),
              itemCount: options.length,
              itemBuilder: (context, index) {
                return OptionItemTile(option: options[index]);
              },
              separatorBuilder: (context, index) => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.screenWidth * 0.35,
                ),
                child: const Divider(color: Colors.white, thickness: 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
