import 'package:dive_connect/features/diver/add_trip/view_models/cubit/add_trip_cubit.dart';
import 'package:dive_connect/features/diver/add_trip/views/widgets/add_trip_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddTripScreen extends StatelessWidget {
  const AddTripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => AddTripCubit(),
        child: AddTripScreenBody(),
      ),
    );
  }
}
