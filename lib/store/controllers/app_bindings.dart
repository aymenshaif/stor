import 'package:get/get.dart';
import 'home_controller.dart';
import 'auth_controller.dart';
import 'admin_categories_controller.dart';
import 'offer_controller.dart';
import 'add_product_controller.dart';
import 'select_product_controller.dart';
import '../localization/locale_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Put controllers here so they're available app-wide
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<AuthController>(() => AuthController());
    Get.lazyPut<AdminCategoriesController>(() => AdminCategoriesController());
    Get.lazyPut<OfferController>(() => OfferController());
    Get.lazyPut<AddProductController>(() => AddProductController());
    Get.lazyPut<SelectProductController>(() => SelectProductController());
    Get.lazyPut<LocaleController>(() => LocaleController());
  }
}
