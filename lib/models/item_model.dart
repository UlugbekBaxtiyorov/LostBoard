class Item {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime dateFound;
  final double latitude;
  final double longitude;
  final String? imagePath;
  final String contactInfo;
  final bool isFound; // true if found item, false if lost item

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.dateFound,
    required this.latitude,
    required this.longitude,
    this.imagePath,
    required this.contactInfo,
    required this.isFound,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'dateFound': dateFound.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'imagePath': imagePath,
      'contactInfo': contactInfo,
      'isFound': isFound ? 1 : 0,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      category: map['category'] as String,
      dateFound: DateTime.parse(map['dateFound'] as String),
      latitude: map['latitude'] as double,
      longitude: map['longitude'] as double,
      imagePath: map['imagePath'] as String?,
      contactInfo: map['contactInfo'] as String,
      isFound: (map['isFound'] as int) == 1,
    );
  }

  Item copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    DateTime? dateFound,
    double? latitude,
    double? longitude,
    String? imagePath,
    String? contactInfo,
    bool? isFound,
  }) {
    return Item(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      dateFound: dateFound ?? this.dateFound,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      imagePath: imagePath ?? this.imagePath,
      contactInfo: contactInfo ?? this.contactInfo,
      isFound: isFound ?? this.isFound,
    );
  }
}

