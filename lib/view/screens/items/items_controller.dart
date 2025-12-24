import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../data/database/sqldb.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/category_model.dart';

class ItemsController extends GetxController {
  SqlDb sqlDb = SqlDb();
  List<ProductModel> data = [];
  StatusRequest statusRequest = StatusRequest.none;
  
  // نستقبل القسم الذي تم الضغط عليه لنعرض اسمه في العنوان
  late CategoryModel categoryModel;

  @override
  void onInit() {
    categoryModel = Get.arguments['categoryModel'];
    getData(categoryModel.id!);
    super.onInit();
  }

  getData(int catId) async {
    statusRequest = StatusRequest.loading;
    update();
    
    // جلب المنتجات التابعة لهذا القسم فقط
    List<Map> response = await sqlDb.readData("SELECT * FROM products WHERE cat_id = $catId");
    
    data.clear();
    for (var item in response) {
      data.add(ProductModel.fromJson(item as Map<String, dynamic>));
    }
    
    statusRequest = StatusRequest.success;
    update();
  }
  
  goToProductDetails(ProductModel productModel) {
    Get.toNamed("/productDetails", arguments: {"productModel": productModel});
  }
}