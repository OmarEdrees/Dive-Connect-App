class TripModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double price;
  final String tripLocation;
  final double tripLat;
  final double tripLng;
  final double averageRating;
  final DateTime createdAt;
  final double? distance;
  TripModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.tripLat,
    required this.tripLng,
    required this.tripLocation,
    required this.averageRating,
    required this.createdAt,
    this.distance,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    return TripModel(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      price: (json['price'] as num).toDouble(),
      tripLat: (json['trip_lat'] as num).toDouble(),
      tripLng: (json['trip_lng'] as num).toDouble(),
      tripLocation: json['trip_location'],
      averageRating: (json['average_rating'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at']),
      distance: json['distance'] != null ? (json['distance'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_url': imageUrl,
      'price': price,
      'trip_lat': tripLat,
      'trip_lng': tripLng,
      'trip_location': tripLocation,
      'average_rating': averageRating,
      'created_at': createdAt.toIso8601String(),
      'distance': distance
    };
  }

  TripModel copyWith({String? id, String? name, String? description, String? imageUrl, double? price, double? tripLat, double? tripLng, String? tripLocation, double? averageRating, DateTime? createdAt, double? distance }) {
    return TripModel(
      id: id ?? this.id,
      name: name ?? this.name,  
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      tripLat: tripLat ?? this.tripLat,
      tripLng: tripLng ?? this.tripLng,
      tripLocation: tripLocation ?? this.tripLocation,
      averageRating: averageRating ?? this.averageRating,
      createdAt: createdAt ?? this.createdAt,
      distance: distance ?? this.distance,
    );
  }
}
