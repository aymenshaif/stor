class Offer {
  final int? id;
  final String title;
  final String description;
  final double discountPercent;
  final int? productId; // optional, if for specific product
  final int duration; // in days
  final String? image; // optional image path

  Offer({
    this.id,
    required this.title,
    required this.description,
    required this.discountPercent,
    this.productId,
    required this.duration,
    this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'discountPercent': discountPercent,
      'productId': productId,
      'duration': duration,
      'image': image,
    };
  }

  factory Offer.fromMap(Map<String, dynamic> map) {
    return Offer(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      discountPercent: map['discountPercent'],
      productId: map['productId'],
      duration: map['duration'] ?? 0,
      image: map['image'],
    );
  }
}
