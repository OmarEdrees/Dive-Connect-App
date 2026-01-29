import 'dart:developer';
import 'dart:io';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/helper/pick_image_or_file.dart';
import 'package:dive_connect/core/network/supabase/database/add_data.dart';
import 'package:dive_connect/core/network/supabase/storage/upload_file.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/create_diver_account_fourth_step.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/create_diver_account_frist_step.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/create_diver_account_second_step.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/widgets/create_diver_account_third_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'create_diver_account_state.dart';

class CreateDiverAccountCubit extends Cubit<CreateDiverAccountState> {
  CreateDiverAccountCubit() : super(CreateDiverAccountInitial());

  int _step = 0;
  get currentStep => _step;

  List<Widget> steps = [
    CreateDiverAccountFristStep(),
    CreateDiverAccountSecondStep(),
    CreateDiverAccountThirdStep(),
    CreateDiverAccountFourthStep(),
  ];

  String divingLocations = "Diving Locations";
  List<String> divingLocationsList = [
    "Hurghada",
    "Sharm El-Sheikh",
    "Dahab",
    "Marsa Allam",
    "Others"
  ];

  String divingCertification = "divingCertifications";
  List<String> divingCertificationsList = [
    "PADI",
    "SSI",
    "CMAS",
    "Others",
  ];

  String tripOffered = "tripOffered";
  List<String> tripOfferedList = [
    "Daily Diving",
    "Wreck Diving",
    "Liveaboard",
    "Shark Diving",
    "Others"
  ];

  String divingEquipment = "divingEquipment";
  List<String> divingEquipmentList = ["Yes", "No"];

  void nextStep() {
    if (_step < steps.length - 1) {
      _step++;
      emit(CreateDiverAccountChangeStep(step: _step));
    } else {
      submitDiverProfile(userId: getIt<SupabaseClient>().auth.currentUser!.id);
    }
  }

  void previousStep() {
    if (_step > 0) {
      _step--;
      emit(CreateDiverAccountChangeStep(step: _step));
    } else {
      emit(BackFromCompleteDiverProfile());
    }
  }

  final fullNameController = TextEditingController();
  final nationalityController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final phoneNumberController = TextEditingController();
  var languagesSpoken = <String>[];
  final divingCardNumberController = TextEditingController();
  final dateOfExpiryController = TextEditingController();
  final yearOfDivingController = TextEditingController();
  final divingLocationController = TextEditingController();
  final divingCertificationController = TextEditingController();
  final numberOfLoggedDivesController = TextEditingController();
  final typeOfTripsController = TextEditingController();
  final shortSummaryController = TextEditingController();
  final diveCenterNameController = TextEditingController();
  final haveDiveEquipmentController = TextEditingController();

  void updateyearOfDiving(String value) {
    yearOfDivingController.text = value;
    emit(CreateDiverAccountUpdated());
  }

  void updateDivingLocation(String value) {
    divingLocationController.text = value;
    emit(CreateDiverAccountUpdated());
  }

  void updateDivingCertification(String value) {
    divingCertificationController.text = value;
    emit(CreateDiverAccountUpdated());
  }

  void haveDiveEquipment(String value) {
    haveDiveEquipmentController.text = value;
    emit(CreateDiverAccountUpdated());
  }

  void updateNumberOfLoggedDives(String value) {
    numberOfLoggedDivesController.text = value;
    emit(CreateDiverAccountUpdated());
  }

  void updateTypeOfTrips(String value) {
    typeOfTripsController.text = value;
    emit(CreateDiverAccountUpdated());
  }

  File? certificationImage;
  Future<void> pickCertification({required BuildContext context}) async {
    emit(CreateDiverAccountLoadingPickCertificate());
    await pickFile(
      context: context,
      onSuccess: (file) {
        certificationImage = file;
        emit(CreateDiverAccountSuccessPickCertificate(image: file));
      },
      onError: (error) =>
          emit(CreateDiverAccountFailedPickCertificate(error: error)),
    );
  }

  File? image;
  Future<void> pickImage({required BuildContext context}) async {
    emit(CreateDiverAccountLoadingPickImage());
    await pickFile(
      context: context,
      onSuccess: (file) {
        image = file;
        emit(CreateDiverAccountSuccessPickImage(image: file));
      },
      onError: (error) => emit(CreateDiverAccountFailedPickImage(error: error)),
    );
  }

  Future<void> submitDiverProfile({required String userId}) async {
    // التحقق من البيانات
    if (fullNameController.text.isEmpty ||
        phoneNumberController.text.isEmpty ||
        divingCardNumberController.text.isEmpty ||
        dateOfExpiryController.text.isEmpty ||
        yearOfDivingController.text.isEmpty ||
        divingLocationController.text.isEmpty ||
        divingCertificationController.text.isEmpty ||
        typeOfTripsController.text.isEmpty ||
        shortSummaryController.text.isEmpty ||
        haveDiveEquipmentController.text.isEmpty ||
        certificationImage == null ||
        image == null) {
      emit(CreateDiverAccountFailed(error: "Please fill all required fields"));
      return;
    }
    emit(CreateDiverAccountLoading());
    try {
      final file = await uploadFileToSupabaseStorage(file: image!);
      await addData(tableName: 'divers_profiles', data: {
        'user_id': userId,
        'full_name': fullNameController.text.trim(),
        'phone_number': phoneNumberController.text.trim(),
        'date_of_birth': dateOfBirthController.text.isEmpty
            ? null
            : DateTime.parse(dateOfBirthController.text).toIso8601String(),
        'nationality': nationalityController.text.isEmpty
            ? "Egyption"
            : nationalityController.text.trim(),
        'profile_image_url': file,
        'cdws_card_number': divingCardNumberController.text.trim(),
        'cdws_card_expiry_date':
            DateTime.parse(dateOfExpiryController.text).toIso8601String(),
        'cdws_card_photo_url': await uploadFileToSupabaseStorage(
          file: certificationImage!,
        ),
        'diving_experience_years': int.parse(yearOfDivingController.text),
        'number_of_logged_dives': numberOfLoggedDivesController.text.isEmpty
            ? null
            : int.parse(numberOfLoggedDivesController.text),
        'diving_locations': [divingLocationController.text],
        'certifications': [divingCertificationController.text],
        'languages': languagesSpoken,
        'provides_equipment': haveDiveEquipmentController.text == "Yes",
        'affiliated_dive_center': diveCenterNameController.text.trim(),
        'trip_types': [typeOfTripsController.text],
        'summary': shortSummaryController.text.trim(),
      });
     await getIt<SupabaseClient>().from("users").update({
        "image": file,
      }).match({
        'id': userId,
      });
      emit(CreateDiverAccountSuccess());
    } catch (e) {
      log(e.toString());
      emit(CreateDiverAccountFailed(error: "Failed to create diver profile"));
    }
  }
}
