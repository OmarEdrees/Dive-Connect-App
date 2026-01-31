import 'dart:developer';
import 'dart:io';
import 'package:dive_connect/core/constants/error_handler.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/helper/location/get_current_location.dart';
import 'package:dive_connect/core/helper/location/location_permission.dart';
import 'package:dive_connect/core/helper/pick_image.dart';
import 'package:dive_connect/core/network/supabase/database/add_data.dart';
import 'package:dive_connect/core/network/supabase/storage/upload_file.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'add_trip_state.dart';

class AddTripCubit extends Cubit<AddTripState> {
  AddTripCubit() : super(AddTripInitial());
  final tripNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageUrlController = TextEditingController();
  final priceController = TextEditingController();
  final tripLocationController = TextEditingController();
  File? file;
  bool enableLocation = false;
  Position? position;
  final formKey = GlobalKey<FormState>();

  Future<void> addTrip() async {
    if (!formKey.currentState!.validate() && file == null) {
      emit(AddTripFailure(errorMessage: "Please fill in all required fields."));
      return;
    }

    emit(AddTripLoading());
    enableLocation = await requestLocationPermission();
    if (enableLocation == true) {
      position = await getCurrentLocation();
    } else {
      emit(EnableLocation());
      return;
    }
    try {
      await addData(
        tableName: "trips",
        data: {
          "diver_id": getIt<SupabaseClient>().auth.currentUser!.id,
          'name': tripNameController.text,
          'description': descriptionController.text,
          'image_url': await uploadFileToSupabaseStorage(file: file!),
          'price': double.tryParse(priceController.text) ?? 0.0,
          'trip_location': tripLocationController.text,
          'trip_lat': position!.latitude,
          'trip_lng': position!.longitude,
          'average_rating': 3.0,
        },
      );
      emit(AddTripSuccess());
    } catch (e) {
      log('6666666666666666666666666666666666666666${e.toString()}');
      emit(AddTripFailure(errorMessage: ErrorHandler.getErrorMessage(e)));
    }
  }

  //
  pickTripImage() async {
    try {
      emit(PickImageLoading());
      final pickedFile = await pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        file = File(pickedFile.path);
        emit(PickImageSuccess());
      }
    } on Exception catch (e) {
      log('0000000000000000000000000000000000000000000000${e.toString()}');
      emit(PickImageFailure(errorMessage: ErrorHandler.getErrorMessage(e)));
    }
  }
}
