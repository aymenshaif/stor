import 'package:get/get.dart';

import '../database/database_helper_merged.dart';
import '../models/product.dart';

class SelectProductController extends GetxController {
  final products = <Product>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  Future<void> loadProducts() async {
    isLoading.value = true;
    try {
      final db = DatabaseHelper();
      final list = await db.getProducts();
      products.assignAll(list);
    } catch (e) {
      // ignore
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      final db = DatabaseHelper();
      await db.deleteProduct(id);
      products.removeWhere((p) => p.id == id);
    } catch (e) {
      // ignore
    }
  }
}
