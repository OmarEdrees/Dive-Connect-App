class CourseCertificate {
  final String id;
  final String enrollmentId;
  final String? certUrl;

  CourseCertificate({
    required this.id,
    required this.enrollmentId,
    this.certUrl,
  });

  factory CourseCertificate.fromMap(Map<String, dynamic> map) {
    return CourseCertificate(
      id: map['id'],
      enrollmentId: map['enrollment_id'],
      certUrl: map['cert_url'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'enrollment_id': enrollmentId,
      'cert_url': certUrl,
    };
  }
}
