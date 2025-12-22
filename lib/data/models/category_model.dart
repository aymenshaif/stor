// Category model
class CategoryModel {
  int? id;
  String? nameAr;
  String? nameEn;
  String? image;

  CategoryModel({this.id, this.nameAr, this.nameEn, this.image});

  CategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['image'] = image;
    return data;
  }
}