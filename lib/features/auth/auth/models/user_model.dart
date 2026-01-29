enum UserStatus { pending, approved, rejected }

// ignore: camel_case_types
enum userRole { diver, tourist }

class UserModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final DateTime createdAt;
  final String image;
  final UserStatus? status;
  List<String>? tokens;

  UserModel({
    required this.id,
    required this.name,
    this.status,
    required this.email,
    this.phone,
    required this.image,
    required this.role,
    required this.createdAt,
    this.tokens,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      role: json['role'],
      image: json['image'],
      createdAt: DateTime.parse(json['created_at']),
      tokens: json['tokens'] is List
          ? List<String>.from(json['tokens'])
          : json['tokens'] is String
              ? [json['tokens']]
              : [],
      status: UserStatus.values.firstWhere(
        (element) => element.name == json['status'],
        orElse: () => UserStatus.pending, // حماية من أي خطأ
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'image': image,
      'created_at': createdAt.toIso8601String(),
      'tokens': tokens,
      'status': status?.name,
    };
  }
}
