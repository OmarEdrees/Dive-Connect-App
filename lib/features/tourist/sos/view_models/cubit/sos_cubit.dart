import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/helper/show_custom_dialog.dart';
import 'package:dive_connect/core/network/supabase/database/add_data.dart';
import 'package:dive_connect/core/notifications/fcm_notification.dart';
import 'package:dive_connect/features/tourist/sos/view_models/cubit/sos_state.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SosCubit extends Cubit<SosState> {
  SosCubit() : super(SosState());

  void selectOption(String option) {
    print('Selecting option: $option');
    emit(state.copyWith(
      selectedOption: option,
      imageUrl: null,
      location: null,
    ));
  }

  Future<void> _fetchUserLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('Location services are disabled');
        emit(state.copyWith(
            location: LocaleKeys.dialog_location_services_disabled.tr()));
        return;
      }

      // Check and request location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('Location permission denied');
          emit(state.copyWith(
              location: LocaleKeys.dialog_location_permission_denied.tr()));
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('Location permission denied forever');
        emit(state.copyWith(
            location:
                LocaleKeys.dialog_location_permission_denied_forever.tr()));
        return;
      }

      // Get high-accuracy position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print('Got position: ${position.latitude}, ${position.longitude}');

      // Attempt to get address from coordinates
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      String location;
      if (placemarks.isEmpty) {
        print('No placemarks returned');
        location = 'Coordinates: ${position.latitude}, ${position.longitude}';
      } else {
        Placemark placemark = placemarks.first;
        print('Placemark details: $placemark');

        String address = [
          placemark.name,
          placemark.street,
          placemark.subLocality,
          placemark.locality,
          placemark.subAdministrativeArea,
          placemark.administrativeArea,
          placemark.country,
        ].where((element) => element != null && element.isNotEmpty).join(', ');

        location = address.isNotEmpty
            ? address
            : 'Coordinates: ${position.latitude}, ${position.longitude}';
        print('Resolved location: $location');
      }

      emit(state.copyWith(location: location));
    } catch (e) {
      print('Error fetching location: $e');
      emit(state.copyWith(
          location: '${LocaleKeys.dialog_failed_to_get_location.tr()}: $e'));
    }
  }

  Future<void> sendSosNotification() async {
    if (state.selectedOption == null) {
      showCustomDialog(
        title: LocaleKeys.dialog_hint.tr(),
        description: LocaleKeys.dialog_select_emergency_type.tr(),
        dialogType: DialogType.info,
      );
      return;
    }
    emit(state.copyWith(isSending: true));
    try {
      await _fetchUserLocation();
      if (state.location == null ||
          state.location!
              .contains(LocaleKeys.dialog_failed_to_get_location.tr()) ||
          state.location!
              .contains(LocaleKeys.dialog_location_permission_denied.tr()) ||
          state.location!.contains(
              LocaleKeys.dialog_location_permission_denied_forever.tr()) ||
          state.location!
              .contains(LocaleKeys.dialog_location_services_disabled.tr())) {
        throw Exception(LocaleKeys.dialog_failed_to_get_location.tr());
      }

      String body =
          '${LocaleKeys.emergency_assistance_requested.tr()}: ${state.selectedOption} at ${state.location ?? LocaleKeys.unknown.tr()}';
      if (state.selectedOption == LocaleKeys.option_lost.tr() &&
          state.imageUrl != null) {
        body += ' | Image URL: ${state.imageUrl}';
      }
      await addData(tableName: "sos_notifications", data: {
        "user_id": getIt<SupabaseClient>().auth.currentUser!.id,
        "title": state.selectedOption,
        "location": body,
      });
      await getIt<NotificationsHelper>().sendNotification(
        title: '${LocaleKeys.tourist_emergency.tr()}: ${state.selectedOption}',
        body: body,
        topic: 'emergency_assistance',
        type: 'emergency',
        imageUrl: getIt<CacheHelper>().getUserModel()!.image,
      );
      showCustomDialog(
        title: LocaleKeys.dialog_success.tr(),
        description: LocaleKeys.dialog_emergency_sent_successfully.tr(),
        dialogType: DialogType.success,
      );
      emit(SosState()); // Clear state after sending
    } catch (e) {
      print('Error sending notification: $e');
      showCustomDialog(
        title: LocaleKeys.dialog_error.tr(),
        description: '${LocaleKeys.dialog_failed_to_send_emergency.tr()}: $e',
        dialogType: DialogType.error,
      );
      emit(state.copyWith(isSending: false));
    }
  }
}
