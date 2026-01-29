class CourseModel {
  final String id;
  final String title;
  final String? description;
  final String? imageUrl;
  final int lecturesCount;
  final String? duration;
  final String? level;
  final List<String> requirements;
  final List<String> outcomes;
  final double? price;
  final bool isFree;

  CourseModel({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    this.lecturesCount = 0,
    this.duration,
    this.level,
    this.requirements = const [],
    this.outcomes = const [],
    this.price,
    this.isFree = false,
  });

  factory CourseModel.fromMap(Map<String, dynamic> map) {
    return CourseModel(
      id: map['id']?.toString() ?? "",
      title: map['title'] ?? "",
      description: map['description'],
      imageUrl: map['image_url'],
      lecturesCount: map['lectures_count'] is int
          ? map['lectures_count']
          : int.tryParse(map['lectures_count'].toString()) ?? 0,

      duration: map['duration'],
      level: map['level'],

      // ---- safe list handling ----
      requirements: _safeStringList(map['requirements']),
      outcomes: _safeStringList(map['outcomes']),

      // ---- safe price handling ----
      price: _toDouble(map['price']),

      isFree: map['is_free'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'lectures_count': lecturesCount,
      'duration': duration,
      'level': level,
      'requirements': requirements,
      'outcomes': outcomes,
      'price': price,
      'is_free': isFree,
    };
  }

  // -------- Helpers ----------
  static List<String> _safeStringList(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) => e.toString()).toList();
    }
    return [];
  }

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString());
  }
}
