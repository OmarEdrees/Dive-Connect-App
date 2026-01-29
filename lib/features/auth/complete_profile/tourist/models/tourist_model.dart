class TouristModel {
  final String id;
  final String profilePicture;
  final String userId;
  final String fullName;
  final String phoneNumber;
  final DateTime? dateOfBirth;
  final String nationality;
  final String currentLocation;
  final String? healthConditions;
  final bool hasDivingInsurance;
  final String preferredContactMethod;
  final bool hasDivingCertificate;
  final String divingLevel;
  final String divingTypePreferred;
  final List<String> languages;
  final DateTime createdAt;

  TouristModel({
    required this.id,
    required this.profilePicture,
    required this.userId,
    required this.fullName,
    required this.phoneNumber,
    this.dateOfBirth,
    required this.nationality,
    required this.currentLocation,
    this.healthConditions,
    required this.hasDivingInsurance,
    required this.preferredContactMethod,
    required this.hasDivingCertificate,
    required this.divingLevel,
    required this.divingTypePreferred,
    required this.languages,
    required this.createdAt,
  });

  factory TouristModel.fromJson(Map<String, dynamic> json) {
    return TouristModel(
      id: json['id'],
      profilePicture: json['profile_image_url'],
      userId: json['user_id'],
      fullName: json['full_name'],
      phoneNumber: json['phone_number'],
      dateOfBirth: json['date_of_birth'] != null
          ? DateTime.parse(json['date_of_birth'])
          : null,
      
      nationality: json['nationality'],
      currentLocation: json['current_location'],
      healthConditions: json['health_conditions'],
      hasDivingInsurance: json['has_diving_insurance'],
      preferredContactMethod: json['preferred_contact_method'],
      hasDivingCertificate: json['has_diving_certificate'],
      divingLevel: json['diving_level'],
      divingTypePreferred: json['diving_type_preferred'],
      languages: List<String>.from(json['languages'] ?? []),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_image_url': profilePicture,
      'user_id': userId,
      'full_name': fullName,
      'phone_number': phoneNumber,
      'date_of_birth': dateOfBirth?.toIso8601String(),
      'nationality': nationality,
      'current_location': currentLocation,
      'health_conditions': healthConditions,
      'has_diving_insurance': hasDivingInsurance,
      'preferred_contact_method': preferredContactMethod,
      'has_diving_certificate': hasDivingCertificate,
      'diving_level': divingLevel,
      'diving_type_preferred': divingTypePreferred,
      'languages': languages,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
