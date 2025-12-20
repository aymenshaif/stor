class Discount {
  final int? id;
  final String title;
  final String description;
  final double discountPercent;
  final String code;
  final String? image; // optional image path

  Discount({
    this.id,
    required this.title,
    required this.description,
    required this.discountPercent,
    required this.code,
    this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'discountPercent': discountPercent,
      'code': code,
      'image': image,
    };
  }

  factory Discount.fromMap(Map<String, dynamic> map) {
    return Discount(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      discountPercent: map['discountPercent'],
      code: map['code'],
      image: map['image'],
    );
  }
}
