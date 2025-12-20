import 'package:get/get.dart';
import '../models/category.dart';
import '../database/database_helper_merged.dart';

class AdminCategoriesController extends GetxController {
  final categories = <Category>[].obs;
  final isLoading = true.obs;

  Future<void> loadCategories() async {
    isLoading.value = true;
    try {
      final dbHelper = DatabaseHelper();
      final all = await dbHelper.getCategories();
      categories.assignAll(all);
    } catch (e) {
      // ignore
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refresh() async {
    await loadCategories();
  }

  Future<void> deleteCategory(int id) async {
    final dbHelper = DatabaseHelper();
    await dbHelper.deleteCategory(id);
    await loadCategories();
  }

  Future<void> insertCategory(Category c) async {
    final dbHelper = DatabaseHelper();
    await dbHelper.insertCategory(c);
    await loadCategories();
  }

  Future<void> updateCategory(Category c) async {
    final dbHelper = DatabaseHelper();
    await dbHelper.updateCategory(c);
    await loadCategories();
  }
}
