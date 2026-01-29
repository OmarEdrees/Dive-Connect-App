import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/database/get_stream_data.dart';
import 'package:dive_connect/core/notifications/fcm_notification.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/diver/sos_requests/models/sos_request_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'get_sos_requests_state.dart';

class GetSosRequestsCubit extends Cubit<GetSosRequestsState> {
  GetSosRequestsCubit() : super(GetSosRequestsLoading()) {
    getSosRequests();
  }

  List<SosRequestModel> sosRequests = [];
  List<SosRequestModel> pendingSosRequests = [];
  List<SosRequestModel> waitingSosRequests = [];
  List<SosRequestModel> completedSosRequests = [];
  StreamSubscription? subscription;
  final supabase = getIt<SupabaseClient>();

  int _retryCount = 0;
  final int _maxRetries = 3;

  void getSosRequests() {
    _listenToSosRequests();
  }

  void _listenToSosRequests() {
    try {
      subscription = streamData(tableName: 'sos_notifications').listen(
        (event) async {
          _retryCount = 0;
          if (event.isNotEmpty) {
            sosRequests.clear();
            pendingSosRequests.clear();
            waitingSosRequests.clear();
            completedSosRequests.clear();
            sosRequests =
                event.map((e) => SosRequestModel.fromJson(e)).toList();

            for (var request in sosRequests) {
              final user = await supabase
                  .from('users')
                  .select()
                  .eq('id', request.userId)
                  .single();
              final index = sosRequests.indexOf(request);
              sosRequests[index] = request.copyWith(
                user: UserModel.fromJson(user),
              );
            }
            for (var request in sosRequests) {
              if (request.status == 'Pending') {
                pendingSosRequests.add(request);
              } else if (request.status == 'Waiting') {
                waitingSosRequests.add(request);
              } else if (request.status == 'Completed') {
                completedSosRequests.add(request);
              }
            }
            final myId = getIt<CacheHelper>().getUserModel()!.id;
            waitingSosRequests.sort((a, b) {
              if (a.diverId == myId && b.diverId != myId) return -1;
              if (a.diverId != myId && b.diverId == myId) return 1;
              return b.createdAt!.compareTo(a.createdAt!);
            });
            emit(GetSosRequestsSuccess());
          } else {
            emit(EmptySosRequests());
          }
        },
        onError: (error) {
          _handleStreamError(error);
        },
      );
    } on Exception catch (e) {
      _handleStreamError(e);
    }
  }

  void _handleStreamError(dynamic error) {
    subscription?.cancel();
    if (_retryCount < _maxRetries - 1) {
      // Try again with Loading state
      _retryCount++;
      emit(GetSosRequestsLoading());
      Future.delayed(const Duration(seconds: 1), () {
        _listenToSosRequests();
      });
    } else {
      // After 3 tries, emit failure
      emit(GetSosRequestsFailure(message: error.toString()));
    }
  }

  updateRequestStatus(
      String requestId, String newStatus, List<String> tokens) async {
    try {
      emit(UpdateRequestStatusLoading());

      await getIt<SupabaseClient>().from("sos_notifications").update({
        'status': newStatus,
        "diver_id": getIt<CacheHelper>().getUserModel()!.id
      }).eq("id", requestId);
      for (final token in tokens ?? []) {
        await getIt<NotificationsHelper>().sendNotification(
          title: newStatus == 'Waiting'
              ? 'Request Accepted'
              : 'Request Completed',
          body: newStatus == 'Waiting'
              ? 'Diver ( ${getIt<CacheHelper>().getUserModel()!.name} ) has accepted your request'
              : 'Diver ( ${getIt<CacheHelper>().getUserModel()!.name} ) has completed your request',
          imageUrl: newStatus == 'Waiting'
              ? getIt<CacheHelper>().getUserModel()!.image
              : null,
          token: token,
        );
      }
      emit(UpdateRequestStatusSuccess());
    } catch (e) {
      emit(UpdateRequestStatusFailure(message: "Failed to update status: $e"));
    }
  }

  @override
  Future<void> close() {
    subscription?.cancel();
    return super.close();
  }
}
