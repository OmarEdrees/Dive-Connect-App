import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/tourist/home/view_models/cubit/get_divers_cubit.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/diver_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'diver_card_skeleton.dart';

class FeaturedDiversListView extends StatelessWidget {
  const FeaturedDiversListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetDiversCubit(),
      child: BlocBuilder<GetDiversCubit, GetDiversState>(
        builder: (context, state) {
          var cubit = context.read<GetDiversCubit>();
          bool isLoading = state is GetDiversLoading;
          return SizedBox(
            height: context.screenHeight * 0.32,
            child: Skeletonizer(
              enabled: isLoading,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: isLoading ? 5 : cubit.divers.length,
                itemBuilder: (context, index) {
                  if (isLoading) {
                    return const DiverCardSkeleton();
                  }
                  return GestureDetector(
                    onTap: () => context.pushNamed(
                      RouteNames.diverDetailsScreen,
                      arguments: cubit.divers[index].toJson(),
                    ),
                    child: DiverCard(diver: cubit.divers[index]),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
