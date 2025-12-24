class OrderModel {
  int? id;
  int? userId;
  String? customerName; // جديد
  double? totalPrice;
  String? address;
  String? phone;
  String? details;
  int? status; // أصبح int بدلاً من String
  String? date;

  OrderModel(
      {this.id,
      this.userId,
      this.customerName,
      this.totalPrice,
      this.address,
      this.phone,
      this.details,
      this.status,
      this.date});

  OrderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    customerName = json['customer_name']; // جديد
    totalPrice = json['total_price'];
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
    data['customer_name'] = customerName; // جديد
    data['total_price'] = totalPrice;
    data['address'] = address;
    data['phone'] = phone;
    data['details'] = details;
    data['status'] = status;
    data['date'] = date;
    return data;
  }
}