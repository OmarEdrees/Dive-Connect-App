class ModuleProgress {
  final String id;
  final String enrollmentId;
  final String moduleId;
  final bool isCompleted;

  ModuleProgress({
    required this.id,
    required this.enrollmentId,
    required this.moduleId,
    this.isCompleted = false,
  });

  factory ModuleProgress.fromMap(Map<String, dynamic> map) {
    return ModuleProgress(
      id: map['id'],
      enrollmentId: map['enrollment_id'],
      moduleId: map['module_id'],
      isCompleted: map['is_completed'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'enrollment_id': enrollmentId,
      'module_id': moduleId,
      'is_completed': isCompleted,
    };
  }
}
