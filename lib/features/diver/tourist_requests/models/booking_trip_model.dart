import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';

class TouristRequestModel {
  final String id;
  final String touristId;
  final String? diverId;
  final String diverName;
  final String tripId;
  final DateTime scheduledDate;
  final String status;
  final String? notes;
  final DateTime createdAt;
  final UserModel? user;
  TripModel? trip;
  TouristRequestModel({
    required this.id,
    required this.touristId,
    required this.diverName,
    required this.tripId,
    required this.scheduledDate,
    required this.status,
    required this.createdAt,
    this.user,
    this.diverId,
    this.notes,
    this.trip,
  });

  factory TouristRequestModel.fromJson(Map<String, dynamic> json) {
    return TouristRequestModel(
      id: json['id'],
      touristId: json['tourist_id'],
      diverId: json['diver_id'],
      diverName: json['diver_name'],
      tripId: json['trip_id'],
      scheduledDate: DateTime.parse(json['scheduled_date']),
      status: json['status'],
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      trip: json['trip'] != null ? TripModel.fromJson(json['trip']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': touristId,
      'diver_id': diverId,
      'diver_name': diverName,
      'trip_id': tripId,
      'scheduled_date': scheduledDate.toIso8601String(),
      'status': status,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'user': user?.toJson(),
      'trip': trip?.toJson(), 
    };
  }

  TouristRequestModel copyWith({
    String? id,
    String? userId,
    String? diverId,
    String? diverName,
    String? tripId,
    DateTime? scheduledDate,
    String? status,
    String? notes,
    DateTime? createdAt,
    UserModel? user,
    TripModel? trip,
  }) {
    return TouristRequestModel(
      id: id ?? this.id,
      touristId: userId ?? touristId,
      diverId: diverId ?? this.diverId,
      diverName: diverName ?? this.diverName,
      tripId: tripId ?? this.tripId,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
      trip: trip ?? this.trip,
    );
  }
}