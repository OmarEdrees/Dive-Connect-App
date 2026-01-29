import 'package:dive_connect/features/auth/auth/models/user_model.dart';

class ReviewModel {
  final String id;
  final String tripId;
  final String userId;
  final double rating;
  final String? comment;
  final DateTime createdAt;
  UserModel? user;
  ReviewModel({
    required this.id,
    required this.tripId,
    required this.userId,
    required this.rating,
    this.comment,
    required this.createdAt,
    this.user,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
      tripId: json['trip_id'],
      userId: json['user_id'],
      rating: double.parse(json['rating'].toString()),
      comment: json['comment'],
      createdAt: DateTime.parse(json['created_at']),
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'trip_id': tripId,
      'user_id': userId,
      'rating': rating,
      'comment': comment,
      'created_at': createdAt.toIso8601String(),
      'user': user?.toJson()
    };
  }

  copyWith({
    String? id,
    String? tripId,
    String? userId,
    double? rating,
    String? comment,
    DateTime? createdAt,
    UserModel? user,
  }) {
    return ReviewModel(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      userId: userId ?? this.userId,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
    );
  }
}
