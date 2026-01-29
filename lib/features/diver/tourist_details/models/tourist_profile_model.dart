class TouristModel {
  final String fullName;
  final String nationality;
  final String phoneNumber;
  final String? divingLevel;
  final String? divingTypePreferred;
  final String? healthConditions;
  final bool hasDivingCertificate;
  final bool hasDivingInsurance;
  final String preferredContactMethod;
  final String currentLocation;
  final List<String>? languages;
  final String? profileImageUrl;

  TouristModel({
    required this.fullName,
    required this.nationality,
    required this.phoneNumber,
    this.divingLevel,
    this.divingTypePreferred,
    this.healthConditions,
    required this.hasDivingCertificate,
    required this.hasDivingInsurance,
    required this.preferredContactMethod,
    required this.currentLocation,
    this.languages,
    this.profileImageUrl,
  });

  factory TouristModel.fromJson(Map<String, dynamic> json) {
    return TouristModel(
      fullName: json['full_name'] as String,
      nationality: json['nationality'] as String,
      phoneNumber: json['phone_number'] as String,
      divingLevel: json['diving_level'] as String?,
      divingTypePreferred: json['diving_type_preferred'] as String?,
      healthConditions: json['health_conditions'] as String?,
      hasDivingCertificate: json['has_diving_certificate'] as bool,
      hasDivingInsurance: json['has_diving_insurance'] as bool,
      preferredContactMethod: json['preferred_contact_method'] as String,
      currentLocation: json['current_location'] as String,
      languages: json['languages'] != null ? List<String>.from(json['languages']) : null,
      profileImageUrl: json['profile_image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'nationality': nationality,
      'phone_number': phoneNumber,
      'diving_level': divingLevel,
      'diving_type_preferred': divingTypePreferred,
      'health_conditions': healthConditions,
      'has_diving_certificate': hasDivingCertificate,
      'has_diving_insurance': hasDivingInsurance,
      'preferred_contact_method': preferredContactMethod,
      'current_location': currentLocation,
      'languages': languages,
      'profile_image_url': profileImageUrl,
    };
  }
}