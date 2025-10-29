class Place {
  final String id;
  final String name;
  final String category;
  final String location;
  final String updatedAt;
  final String description;
  final String imageUrl;
  final bool isPopular;
  final bool isNew;
  final String? price;     
  final String? duration;

  Place({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.updatedAt,
    required this.description,
    required this.imageUrl,
    this.isPopular = false,
    this.isNew = false,
    this.price,
    this.duration,
    
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      location: json['location'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      isPopular: json['isPopular'] ?? false,
      isNew: json['isNew'] ?? false,
      price: json['price'],       
      duration: json['duration'],
     
    );
  }
}
