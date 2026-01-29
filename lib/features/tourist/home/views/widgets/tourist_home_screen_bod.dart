import 'package:dive_connect/core/constants/app_constants.dart';
import 'package:dive_connect/features/tourist/home/view_models/tourist_bottom_nav_bar/tourist_bottom_nav_bar_cubit.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TouristHomeScreenBody extends StatelessWidget {
  const TouristHomeScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TouristBottomNavBarCubit(),
      child: BlocBuilder<TouristBottomNavBarCubit, int>(
        builder: (context, state) {
          return Stack(
            children: [
              AppConstants.touristScreens[state],
              CustomBottomNavBar(
                items: AppConstants.touristBottomNavigationBarItems,
                selectedIndex: state,
                onTap: (index) => context
                    .read<TouristBottomNavBarCubit>()
                    .changeIndex(index),
              ),
            ],
          );
        },
      ),
    );
  }
}


