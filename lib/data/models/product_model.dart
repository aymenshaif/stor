// Product model
class ProductModel {
  int? id;
  int? catId;
  String? nameAr;
  String? nameEn;
  String? descriptionAr;
  String? descriptionEn;
  String? image;
  double? price;
  int? isDiscount; // 0 or 1
  double? discountPrice;
  int? isFeatured; // 0 or 1
  // حقل إضافي للتحكم في الواجهة (ليس في قاعدة البيانات مباشرة)
  bool? isFavorite; 

  ProductModel({
    this.id,
    this.catId,
    this.nameAr,
    this.nameEn,
    this.descriptionAr,
    this.descriptionEn,
    this.image,
    this.price,
    this.isDiscount,
    this.discountPrice,
    this.isFeatured,
    this.isFavorite = false,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    catId = json['cat_id'];
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    descriptionAr = json['description_ar'];
    descriptionEn = json['description_en'];
    image = json['image'];
    // Sqflite sometimes returns int for numbers, so we parse carefully
    price = double.tryParse(json['price'].toString());
    isDiscount = json['is_discount'];
    discountPrice = double.tryParse(json['discount_price'].toString());
    isFeatured = json['is_featured'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['cat_id'] = catId;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['description_ar'] = descriptionAr;
    data['description_en'] = descriptionEn;
    data['image'] = image;
    data['price'] = price;
    data['is_discount'] = isDiscount;
    data['discount_price'] = discountPrice;
    data['is_featured'] = isFeatured;
    return data;
  }
}