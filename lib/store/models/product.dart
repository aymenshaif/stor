// lib/models/product.dart
class Product {
  final int? id; // سيكون null عند الإضافة ويتم تعيينه تلقائياً
  final double price;
  final String title;
  final String subTitle;
  final String description;
  final String image;
  final int? categoryId;

  Product({
    this.id, // جعل id اختياري للإضافة الجديدة
    required this.price,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.image,
    this.categoryId,
  });

  // تحويل Product إلى Map لتخزينه في SQLite
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id, // فقط إذا كان id موجوداً
      'price': price,
      'title': title,
      'subTitle': subTitle,
      'description': description,
      'image': image,
      'category_id': categoryId,
    };
  }

  // تحويل Map من SQLite إلى Product
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'], // سيتم تعيينه تلقائياً من القاعدة
      price: map['price'],
      title: map['title'],
      subTitle: map['subTitle'],
      description: map['description'],
      image: map['image'],
      categoryId: map['category_id'],
    );
  }
}
