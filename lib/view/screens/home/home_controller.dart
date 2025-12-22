import 'package:aymen/view/screens/cart/cart_screen.dart';
import 'package:aymen/view/screens/favorites/favorite_screen.dart';
import 'package:aymen/view/screens/settings/settings_screen.dart';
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

// استيراد الشاشات
import 'home_page.dart'; // الصفحة الرئيسية الحقيقية التي صممنا واجهتها
import 'screen_placeholders.dart'; // الشاشات المؤقتة لباقي التبويبات

abstract class HomeController extends GetxController {
  initialData();
  getData();
  goToProductDetails(ProductModel productModel);
  checkSearch(String val);
  onSearchItems();
  changePage(int i);
}

class HomeControllerImp extends HomeController {
  
  // --- الخدمات وقاعدة البيانات ---
  SqlDb sqlDb = SqlDb();
  SettingsService myServices = Get.find();

  // --- المتغيرات الأساسية ---
  StatusRequest statusRequest = StatusRequest.none;
  
  // قوائم البيانات
  List<CategoryModel> categories = [];
  List<ProductModel> products = [];
  List<AdModel> ads = [];

  // --- متغيرات البحث ---
  TextEditingController? searchController;
  bool isSearch = false;
  List<ProductModel> listDataSearch = []; 

  // --- متغيرات شريط التنقل (Bottom Navigation) ---
  int currentBodyIndex = 0;
  
  // قائمة الصفحات (تم تحديث العنصر الأول ليكون HomePage)
  List<Widget> listPage = [
    const HomePage(),                 
    const FavoriteScreen(), 
    const CartScreen(),
    const SettingsScreen(),  
  ];

  // قائمة عناوين الصفحات (للترجمة)
  List<String> titlebottomappbar = [
    "home",
    "favorites",
    "cart",
    "settings"
  ];
  
  // قائمة الأيقونات
  List<IconData> iconbottomappbar = [
    Icons.home,
    Icons.favorite_border,
    Icons.shopping_cart_outlined,
    Icons.settings,
  ];

  // ===========================================================================
  // 1. INITIALIZATION & DATA FETCHING
  // ===========================================================================
  @override
  initialData() {
    searchController = TextEditingController();
    getData(); 
  }

  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    // --- (Data Seeding) ملء البيانات تلقائياً إذا كانت فارغة ---
    await _seedDataIfEmpty(); 
    // --------------------------------------------------------

    // 1. جلب الأقسام
    var catsData = await sqlDb.readData("SELECT * FROM categories");
    
    // 2. جلب المنتجات (المميزة للعرض في الرئيسية)
    // يمكنك تغيير الشرط لعرض كل المنتجات إذا أردت
    var prodsData = await sqlDb.readData("SELECT * FROM products"); 
    
    // 3. جلب الإعلانات
    var adsData = await sqlDb.readData("SELECT * FROM ads");

    // تنظيف القوائم قبل التعبئة
    categories.clear();
    products.clear();
    ads.clear();

    // التحويل من Map (JSON) إلى Models
    for (var item in catsData) {
      categories.add(CategoryModel.fromJson(item));
    }
    
    for (var item in prodsData) {
      products.add(ProductModel.fromJson(item));
    }

    for (var item in adsData) {
      ads.add(AdModel.fromJson(item));
    }

    statusRequest = StatusRequest.success;
    update();
  }

  // ===========================================================================
  // 2. SEARCH LOGIC
  // ===========================================================================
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
    
    // البحث الجزئي (LIKE) في الاسم العربي أو الإنجليزي
    String query = '''
      SELECT * FROM products 
      WHERE name_ar LIKE '%${searchController!.text}%' 
      OR name_en LIKE '%${searchController!.text}%'
    ''';
    
    var response = await sqlDb.readData(query);
    
    listDataSearch.clear();
    for (var item in response) {
      listDataSearch.add(ProductModel.fromJson(item));
    }
    
    statusRequest = StatusRequest.success;
    update();
  }

  // ===========================================================================
  // 3. NAVIGATION LOGIC
  // ===========================================================================
  @override
  changePage(int i) {
    currentBodyIndex = i;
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

  // ===========================================================================
  // 4. DATA SEEDING (خاص بالمطور - لتعبئة البيانات تلقائياً)
  // ===========================================================================
  _seedDataIfEmpty() async {
    // نتحقق من جدول الأقسام، إذا كان فارغاً نعتبر أن التطبيق جديد
    List<Map> checkCats = await sqlDb.readData("SELECT * FROM categories");
    
    if (checkCats.isEmpty) {
      print("Starting Data Seeding..."); // لطباعة رسالة في الكونسول للمتابعة
      
      // 1. إضافة أقسام
      await sqlDb.insertData("INSERT INTO categories (name_ar, name_en, image) VALUES ('هواتف', 'Phones', '${AppImages.mobile}')");
      await sqlDb.insertData("INSERT INTO categories (name_ar, name_en, image) VALUES ('لابتوبات', 'Laptops', '${AppImages.laptop}')");
      await sqlDb.insertData("INSERT INTO categories (name_ar, name_en, image) VALUES ('سماعات', 'Headsets', '${AppImages.headset}')");

      // الحصول على الـ IDs الجديدة لربط المنتجات بها
      List<Map> cats = await sqlDb.readData("SELECT * FROM categories");
      int phoneId = cats[0]['id'];
      int laptopId = cats[1]['id'];
      int headsetId = cats[2]['id'];

      // 2. إضافة منتجات (Phones)
      await sqlDb.insertData('''
        INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_featured, is_discount, discount_price) 
        VALUES ($phoneId, 'ايفون 14 برو', 'iPhone 14 Pro', 'أحدث هاتف من ابل مع كاميرا قوية وشاشة رائعة.', 'The latest Apple phone with powerful camera.', '${AppImages.mobile}', 999.99, 1, 0, 0)
      ''');
       await sqlDb.insertData('''
        INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_featured, is_discount, discount_price) 
        VALUES ($phoneId, 'سامسونج جالاكسي S23', 'Samsung S23', 'هاتف بنظام أندرويد قوي وسريع.', 'Powerful Android phone.', '${AppImages.mobile}', 850.00, 0, 1, 800.00)
      ''');

      // 3. إضافة منتجات (Laptops)
      await sqlDb.insertData('''
        INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_featured, is_discount, discount_price) 
        VALUES ($laptopId, 'ماك بوك برو', 'MacBook Pro', 'لابتوب قوي للمطورين والمصممين.', 'Powerful laptop for devs.', '${AppImages.laptop}', 2500.00, 1, 0, 0)
      ''');

      // 4. إضافة منتجات (Headsets)
      await sqlDb.insertData('''
        INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_featured, is_discount, discount_price) 
        VALUES ($headsetId, 'سماعة بلوتوث', 'Bluetooth Headset', 'سماعة عالية الجودة وعازلة للضوضاء.', 'High quality noise cancelling headset.', '${AppImages.headset}', 150.00, 0, 0, 0)
      ''');

      // 5. إضافة إعلانات (Ads)
      await sqlDb.insertData("INSERT INTO ads (title, description, image) VALUES ('خصم كبير', 'خصم 50% على الايفون بمناسبة الافتتاح', '${AppImages.saleTag}')");
      await sqlDb.insertData("INSERT INTO ads (title, description, image) VALUES ('توصيل مجاني', 'اطلب الآن واحصل على توصيل مجاني لجميع المحافظات', '${AppImages.deliveryTruck}')");
      
      print("Data Seeding Completed Successfully!");
    }
  }
}