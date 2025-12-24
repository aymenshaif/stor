import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/services/settings_service.dart';
import '../../../data/database/sqldb.dart';
import '../../../data/models/product_model.dart';

class FavoriteController extends GetxController {
  SqlDb sqlDb = SqlDb();
  SettingsService myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;

  List<ProductModel> data = [];
  Map<int, bool> isFavorite = {};

  @override
  void onInit() {
    super.onInit();
    getFavoriteIds(); // لجلب القلوب الحمراء
    view(); // لجلب القائمة للصفحة
  }

  getFavoriteIds() async {
    String userId = myServices.sharedPrefs.getString("id")!;
    List<Map> response = await sqlDb.readData("SELECT product_id FROM favorites WHERE user_id = $userId");
    for (var row in response) {
      isFavorite[row['product_id']] = true;
    }
    update();
  }

  toggleFavorite(int productId) async {
    isFavorite[productId] = !(isFavorite[productId] ?? false);
    
    // إذا ألغينا المفضلة وكنا داخل صفحة المفضلة، نحذفه من القائمة المعروضة فوراً
    if (isFavorite[productId] == false) {
       data.removeWhere((element) => element.id == productId);
    }
    
    update(); // تحديث الواجهة

    String userId = myServices.sharedPrefs.getString("id")!;

    if (isFavorite[productId] == true) {
      await sqlDb.insertData(
        "INSERT INTO favorites (user_id, product_id) VALUES ($userId, $productId)"
      );
    } else {
      await sqlDb.deleteData(
        "DELETE FROM favorites WHERE user_id = $userId AND product_id = $productId"
      );
    }
    
    // إعادة جلب البيانات لضمان التزامن
    if (isFavorite[productId] == true) {
       view(); 
    }
  }

  view() async {
    // لا نضع Loading هنا لكي لا تومض الشاشة عند كل تحديث بسيط
    String userId = myServices.sharedPrefs.getString("id")!;
    String query = '''
      SELECT products.* FROM products 
      INNER JOIN favorites ON favorites.product_id = products.id 
      WHERE favorites.user_id = $userId
    ''';
    List<Map> response = await sqlDb.readData(query);
    data.clear();
    for (var item in response) {
      data.add(ProductModel.fromJson(item as Map<String, dynamic>));
    }
    update();
  }
}