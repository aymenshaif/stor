class CartModel {
  int? id; // Cart ID
  int? userId;
  int? productId;
  int? quantity;
  
  // بيانات المنتج للعرض (تأتي من عملية JOIN)
  String? productNameAr;
  String? productNameEn;
  double? price;
  String? image;

  CartModel({
    this.id, 
    this.userId, 
    this.productId, 
    this.quantity,
    this.productNameAr,
    this.productNameEn,
    this.price,
    this.image
  });

  CartModel.fromJson(Map<String, dynamic> json) {
    id = json['id']; // id من جدول cart
    userId = json['user_id'];
    productId = json['product_id'];
    quantity = json['quantity'];
    
    // هذه الحقول سنقوم بجلبها عبر SQL Query يربط الجدولين
    if (json['name_ar'] != null) productNameAr = json['name_ar'];
    if (json['name_en'] != null) productNameEn = json['name_en'];
    if (json['price'] != null) price = double.tryParse(json['price'].toString());
    if (json['image'] != null) image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['product_id'] = productId;
    data['quantity'] = quantity;
    return data;
  }
}