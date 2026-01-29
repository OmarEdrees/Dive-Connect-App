class DiverModel {
  final String id;
  final String userId;
  final String fullName;
  final String phoneNumber;
  final DateTime? dateOfBirth;
  final String nationality;
  final String profileImageUrl;
  final String cdwsCardNumber;
  final DateTime cdwsCardExpiryDate;
  final String cdwsCardPhotoUrl;
  final int divingExperienceYears;
  final int? numberOfLoggedDives;
  final String divingLocations;
  final String certifications;
  final List<String> languages;
  final bool providesEquipment;
  final String? affiliatedDiveCenter;
  final String tripTypes;
  final String? summary;
  final bool verified;
  final DateTime createdAt;

  DiverModel({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.phoneNumber,
    this.dateOfBirth,
    required this.nationality,
    required this.profileImageUrl,
    required this.cdwsCardNumber,
    required this.cdwsCardExpiryDate,
    required this.cdwsCardPhotoUrl,
    required this.divingExperienceYears,
    this.numberOfLoggedDives,
    required this.divingLocations,
    required this.certifications,
    required this.languages,
    required this.providesEquipment,
    this.affiliatedDiveCenter,
    required this.tripTypes,
    this.summary,
    required this.verified,
    required this.createdAt,
  });

  factory DiverModel.fromJson(Map<String, dynamic> json) {
    return DiverModel(
      id: json['id'],
      userId: json['user_id'],
      fullName: json['full_name'],
      phoneNumber: json['phone_number'],
      dateOfBirth: json['date_of_birth'] != null
          ? DateTime.parse(json['date_of_birth'])
          : null,
      nationality: json['nationality'],
      profileImageUrl: json['profile_image_url'],
      cdwsCardNumber: json['cdws_card_number'],
      cdwsCardExpiryDate: DateTime.parse(json['cdws_card_expiry_date']),
      cdwsCardPhotoUrl: json['cdws_card_photo_url'],
      divingExperienceYears: json['diving_experience_years'],
      numberOfLoggedDives: json['number_of_logged_dives'],
      divingLocations: json['diving_locations'],
      certifications: json['certifications'],
      languages: List<String>.from(json['languages'] ?? []),
      providesEquipment: json['provides_equipment'],
      affiliatedDiveCenter: json['affiliated_dive_center'],
      tripTypes: json['trip_types'],
      summary: json['summary'],
      verified: json['verified'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'full_name': fullName,
      'phone_number': phoneNumber,
      'date_of_birth': dateOfBirth?.toIso8601String(),
      'nationality': nationality,
      'profile_image_url': profileImageUrl,
      'cdws_card_number': cdwsCardNumber,
      'cdws_card_expiry_date': cdwsCardExpiryDate.toIso8601String(),
      'cdws_card_photo_url': cdwsCardPhotoUrl,
      'diving_experience_years': divingExperienceYears,
      'number_of_logged_dives': numberOfLoggedDives,
      'diving_locations': divingLocations,
      'certifications': certifications,
      'languages': languages,
      'provides_equipment': providesEquipment,
      'affiliated_dive_center': affiliatedDiveCenter,
      'trip_types': tripTypes,
      'summary': summary,
      'verified': verified,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
