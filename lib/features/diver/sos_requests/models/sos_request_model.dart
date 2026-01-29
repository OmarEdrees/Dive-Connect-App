import 'package:dive_connect/features/auth/auth/models/user_model.dart';

class SosRequestModel {
  final String id;
  final String userId;
  final String title;
  final String location;
  final String status;
  final String? diverId;
  final String? createdAt;
  UserModel? user;
  SosRequestModel(
      {required this.id,
      this.user,
      this.diverId,
      this.createdAt,
      required this.userId,
      required this.title,
      required this.location,
      required this.status});

  factory SosRequestModel.fromJson(Map<String, dynamic> json) {
    return SosRequestModel(
      id: json['id'],
      userId: json['user_id'],
      diverId: json['diver_id'],
      createdAt: json['created_at'],
      title: json['title'],
      location: json['location'],
      status: json['status'],
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }
  toJson() => {
        'id': id,
        'user_id': userId,
        'title': title,
        'location': location,
        'status': status,
        'user': user?.toJson(),
      };
  copyWith({
    String? id,
    String? userId,
    String? title,
    String? location,
    String? status,
    UserModel? user,
  }) {
    return SosRequestModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      location: location ?? this.location,
      status: status ?? this.status,
      user: user ?? this.user,
    );
  }

  @override
  String toString() {
    // TODO: implement toString
    return 'SosRequestModel{id: $id, userId: $userId, title: $title, location: $location, status: $status, user: $user}';
  }
}
