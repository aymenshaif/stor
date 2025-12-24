import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/services/settings_service.dart';
import '../../../data/database/sqldb.dart';

class AdminHomeController extends GetxController {
  SqlDb sqlDb = SqlDb();
  SettingsService myServices = Get.find();
  
  StatusRequest statusRequest = StatusRequest.none;

  // متغيرات الإحصائيات
  int productsCount = 0;
  int categoriesCount = 0;
  int ordersCount = 0;
  int usersCount = 0;

  @override
  void onInit() {
    getDashboardData();
    super.onInit();
  }

  getDashboardData() async {
    statusRequest = StatusRequest.loading;
    update();

    // جلب أعداد البيانات من الجداول
    List<Map> products = await sqlDb.readData("SELECT COUNT(*) as count FROM products");
    List<Map> categories = await sqlDb.readData("SELECT COUNT(*) as count FROM categories");
    // نجلب فقط الطلبات التي حالتها 'pending' (قيد الانتظار)
    List<Map> orders = await sqlDb.readData("SELECT COUNT(*) as count FROM orders WHERE status = 'pending'");
    List<Map> users = await sqlDb.readData("SELECT COUNT(*) as count FROM users WHERE role = 'user'");

    productsCount = products[0]['count'];
    categoriesCount = categories[0]['count'];
    ordersCount = orders[0]['count'];
    usersCount = users[0]['count'];

    statusRequest = StatusRequest.success;
    update();
  }

  // دوال التنقل
  goToCategories() {
    Get.toNamed(AppRoutes.adminCategories);
  }

  goToProducts() {
    Get.toNamed(AppRoutes.adminProducts);
  }

  goToAds() {
    Get.toNamed(AppRoutes.adminAds);
  }

  goToOrders() {
    Get.toNamed(AppRoutes.adminOrders);
  }

  // تسجيل الخروج
  logout() {
    myServices.sharedPrefs.clear(); // مسح البيانات
    Get.offAllNamed(AppRoutes.login); // العودة لصفحة الدخول
  }
}