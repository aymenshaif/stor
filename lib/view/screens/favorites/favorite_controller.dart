// Favorite controller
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

  // قائمة المنتجات المفضلة للعرض
  List<ProductModel> data = [];
  
  // خريطة لتخزين حالة المفضلة لكل منتج (ID -> Boolean)
  // نستخدمها لتلوين القلب بسرعة في الصفحة الرئيسية
  Map<int, bool> isFavorite = {};

  @override
  void onInit() {
    // عند البدء، نقوم بجلب المفضلة لمعرفة ماذا يلون بالأحمر
    view(); 
    super.onInit();
  }

  // 1. تبديل الحالة (إضافة/حذف) عند الضغط على القلب
  toggleFavorite(int productId) async {
    // تبديل الحالة مؤقتاً في الواجهة (للسرعة)
    isFavorite[productId] = !(isFavorite[productId] ?? false);
    update(); // تحديث الواجهة فوراً

    String userId = myServices.sharedPrefs.getString("id")!;

    if (isFavorite[productId] == true) {
      // إضافة للقاعدة
      await sqlDb.insertData(
        "INSERT INTO favorites (user_id, product_id) VALUES ($userId, $productId)"
      );
      Get.rawSnackbar(
        messageText: const Text("تمت الإضافة للمفضلة", style: TextStyle(color: Colors.white)),
        duration: const Duration(seconds: 1)
      );
    } else {
      // حذف من القاعدة
      await sqlDb.deleteData(
        "DELETE FROM favorites WHERE user_id = $userId AND product_id = $productId"
      );
       Get.rawSnackbar(
        messageText: const Text("تم الحذف من المفضلة", style: TextStyle(color: Colors.white)),
        duration: const Duration(seconds: 1)
      );
    }
    // تحديث القائمة الكاملة في الخلفية
    view(); 
  }

  // 2. جلب المنتجات المفضلة (لصفحة المفضلة)
  view() async {
    // لا نعرض Loading هنا لكي لا يعيق تصفح الصفحة الرئيسية
    // statusRequest = StatusRequest.loading; 
    // update();

    String userId = myServices.sharedPrefs.getString("id")!;

    // Join لجلب تفاصيل المنتج
    String query = '''
      SELECT favorites.*, products.* FROM favorites 
      INNER JOIN products ON favorites.product_id = products.id 
      WHERE favorites.user_id = $userId
    ''';

    List<Map> response = await sqlDb.readData(query);

    data.clear();
    for (var item in response) {
      // هنا نستخدم التصحيح (as Map<String, dynamic>)
      ProductModel model = ProductModel.fromJson(item as Map<String, dynamic>);
      data.add(model);
      
      // تحديث الخريطة
      isFavorite[model.id!] = true;
    }
    
    update();
  }
}