class CourseModule {
  final String id;
  final String courseId;
  final String title;
  final String? description;
  final String? videoUrl;
  final String? duration;
  final String type;
  final List<String>? attachments;
  final int orderNumber;

  CourseModule({
    required this.id,
    required this.courseId,
    required this.title,
    this.description,
    this.videoUrl,
    this.duration,
    this.type = "video",
    this.attachments,
    required this.orderNumber,
  });

  factory CourseModule.fromMap(Map<String, dynamic> map) {
    return CourseModule(
      id: map['id'],
      courseId: map['course_id'],
      title: map['title'],
      description: map['description'],
      videoUrl: map['video_url'],
      duration: map['duration'],
      type: map['type'] ?? "video",
      attachments: map['attachments'] != null ? List<String>.from(map['attachments']) : null,
      orderNumber: map['order_number'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'course_id': courseId,
      'title': title,
      'description': description,
      'video_url': videoUrl,
      'duration': duration,
      'type': type,
      'attachments': attachments,
      'order_number': orderNumber,
    };
  }
}
