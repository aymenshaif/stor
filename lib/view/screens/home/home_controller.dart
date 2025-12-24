import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_images.dart'; 
import '../../../core/services/settings_service.dart';
import '../../../data/database/sqldb.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/ad_model.dart';

import 'home_page.dart'; 
import '../favorites/favorite_screen.dart'; 
import '../cart/cart_screen.dart';
import '../settings/settings_screen.dart';

abstract class HomeController extends GetxController {
  initialData();
  getData();
  goToProductDetails(ProductModel productModel);
  checkSearch(String val);
  onSearchItems();
  changePage(int i);
}

class HomeControllerImp extends HomeController {
  
  SqlDb sqlDb = SqlDb();
  SettingsService myServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;
  
  List<CategoryModel> categories = [];
  List<ProductModel> products = [];
  List<AdModel> ads = [];

  TextEditingController? searchController;
  bool isSearch = false;
  List<ProductModel> listDataSearch = []; 

  int currentPage = 0; 
  
  List<Widget> listPage = [
    const HomePage(),                 
    const FavoriteScreen(), 
    const CartScreen(),
    const SettingsScreen(),  
  ];

  @override
  initialData() {
    searchController = TextEditingController();
    getData(); 
  }

  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    await _seedDataIfEmpty(); 

    var catsData = await sqlDb.readData("SELECT * FROM categories");
    var prodsData = await sqlDb.readData("SELECT * FROM products"); 
    var adsData = await sqlDb.readData("SELECT * FROM ads");

    categories.clear();
    products.clear();
    ads.clear();

    for (var item in catsData) {
      categories.add(CategoryModel.fromJson(item as Map<String, dynamic>));
    }
    
    for (var item in prodsData) {
      products.add(ProductModel.fromJson(item as Map<String, dynamic>));
    }

    for (var item in adsData) {
      ads.add(AdModel.fromJson(item as Map<String, dynamic>));
    }

    statusRequest = StatusRequest.success;
    update();
  }

  @override
  checkSearch(String val) {
    if (val == "") {
      statusRequest = StatusRequest.none;
      isSearch = false;
    } else {
      isSearch = true;
      onSearchItems();
    }
    update();
  }

  @override
  onSearchItems() async {
    statusRequest = StatusRequest.loading;
    update();
    String query = '''
      SELECT * FROM products 
      WHERE name_ar LIKE '%${searchController!.text}%' 
      OR name_en LIKE '%${searchController!.text}%'
    ''';
    var response = await sqlDb.readData(query);
    listDataSearch.clear();
    for (var item in response) {
      listDataSearch.add(ProductModel.fromJson(item as Map<String, dynamic>));
    }
    statusRequest = StatusRequest.success;
    update();
  }

  @override
  changePage(int i) {
    currentPage = i;
    update();
  }

  @override
  goToProductDetails(ProductModel productModel) {
    Get.toNamed(AppRoutes.productDetails, arguments: {
      "productModel": productModel
    });
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  _seedDataIfEmpty() async {
    List<Map> checkCats = await sqlDb.readData("SELECT * FROM categories");
    if (checkCats.isEmpty) {
      // بيانات افتراضية للتجربة فقط
      print("--- Starting Data Seeding ---"); 
      await sqlDb.insertData("INSERT INTO categories (name_ar, name_en, image) VALUES ('هواتف', 'Phones', '${AppImages.mobile}')");
      await sqlDb.insertData("INSERT INTO categories (name_ar, name_en, image) VALUES ('لابتوبات', 'Laptops', '${AppImages.laptop}')");
      await sqlDb.insertData("INSERT INTO categories (name_ar, name_en, image) VALUES ('سماعات', 'Headsets', '${AppImages.headset}')");

      List<Map> cats = await sqlDb.readData("SELECT * FROM categories");
      int phoneId = cats[0]['id'];
      int laptopId = cats[1]['id'];
      int headsetId = cats[2]['id'];

      await sqlDb.insertData("INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_featured, is_discount, discount_price) VALUES ($phoneId, 'ايفون 14 برو', 'iPhone 14 Pro', 'أحدث هاتف من ابل.', 'Apple phone.', '${AppImages.mobile}', 999.99, 1, 0, 0)");
      await sqlDb.insertData("INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_featured, is_discount, discount_price) VALUES ($phoneId, 'سامسونج S23', 'Samsung S23', 'هاتف اندرويد.', 'Android phone.', '${AppImages.mobile}', 850.00, 0, 1, 800.00)");
      await sqlDb.insertData("INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_featured, is_discount, discount_price) VALUES ($laptopId, 'ماك بوك برو', 'MacBook Pro', 'لابتوب.', 'Pro Laptop.', '${AppImages.laptop}', 2500.00, 1, 0, 0)");
      await sqlDb.insertData("INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_featured, is_discount, discount_price) VALUES ($headsetId, 'سماعة سوني', 'Sony Headset', 'عازلة للضوضاء.', 'Noise cancelling.', '${AppImages.headset}', 150.00, 0, 0, 0)");

      await sqlDb.insertData("INSERT INTO ads (title, description, image) VALUES ('عروض الصيف', 'خصومات 50%', '${AppImages.saleTag}')");
      await sqlDb.insertData("INSERT INTO ads (title, description, image) VALUES ('توصيل سريع', 'خدمة مميزة', '${AppImages.deliveryTruck}')");
    }
  }
}