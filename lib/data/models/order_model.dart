class OrderModel {
  int? id;
  int? userId;
  double? totalPrice;
  String? address;
  String? phone;
  String? details; // تفاصيل المنتجات (مثلاً: ايفون x 2, سماعة x 1)
  String? status; // pending, accepted, rejected
  String? date;

  OrderModel({
    this.id,
    this.userId,
    this.totalPrice,
    this.address,
    this.phone,
    this.details,
    this.status,
    this.date,
  });

  OrderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    totalPrice = double.tryParse(json['total_price'].toString());
    address = json['address'];
    phone = json['phone'];
    details = json['details'];
    status = json['status'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['total_price'] = totalPrice;
    data['address'] = address;
    data['phone'] = phone;
    data['details'] = details;
    data['status'] = status;
    data['date'] = date;
    return data;
  }
}