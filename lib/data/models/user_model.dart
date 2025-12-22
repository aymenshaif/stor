// User model
class UserModel {
  int? id;
  String? username;
  String? email;
  String? password;
  String? phone;
  String? role; // 'admin' or 'user'

  UserModel({this.id, this.username, this.email, this.password, this.phone, this.role});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    role = json['role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['username'] = username;
    data['email'] = email;
    data['password'] = password;
    data['phone'] = phone;
    data['role'] = role;
    return data;
  }
}