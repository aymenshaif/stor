class Category {
  final int? id;
  final String name;
  final String? image;
  final int isActive;

  Category({
    this.id,
    required this.name,
    this.image,
    this.isActive = 1,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'image': image,
      'isActive': isActive,
    };
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'],
      name: map['name'],
      image: map['image'],
      isActive: map['isActive'] ?? 1,
    );
  }
}
