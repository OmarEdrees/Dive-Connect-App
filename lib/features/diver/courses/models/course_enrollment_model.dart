class CourseEnrollment {
  final String id;
  final String diverId;
  final String courseId;
  final String status;
  final int progress;
  final String? currentModuleId;

  CourseEnrollment({
    required this.id,
    required this.diverId,
    required this.courseId,
    this.status = "in_progress",
    this.progress = 0,
    this.currentModuleId,
  });

  factory CourseEnrollment.fromMap(Map<String, dynamic> map) {
    return CourseEnrollment(
      id: map['id'],
      diverId: map['diver_id'],
      courseId: map['course_id'],
      status: map['status'] ?? "in_progress",
      progress: map['progress'] ?? 0,
      currentModuleId: map['current_module_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'diver_id': diverId,
      'course_id': courseId,
      'status': status,
      'progress': progress,
      'current_module_id': currentModuleId,
    };
  }
}
