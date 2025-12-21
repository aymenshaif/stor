import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../database/database_helper_merged.dart';

// Added GetSingleTickerProviderStateMixin to handle AnimationController for fade animation, moved from HomeScreen StatefulWidget
class HomeController extends GetxController with GetSingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  // Getter to access fade animation from HomeScreen
  Animation<double> get fadeAnimation => _fadeAnimation;
  final currentBannerIndex = 0.obs;
  final selectedCategoryIndex = 0.obs;
  final categories = <Category>[].obs;
  final isLoadingCategories = true.obs;
  final featuredCategoryIndex = RxnInt();

  final featuredProducts = <Product>[].obs;
  final isLoading = true.obs;

  // Products list and search
  final products = <Product>[].obs;
  final filteredProducts = <Product>[].obs;
  final isLoadingProducts = true.obs;
  final searchQuery = ''.obs;
  final searchController = TextEditingController();

  bool _productsInitialized = false;

  Future<void> loadProducts({int? categoryId}) async {
    if (_productsInitialized) {
      // if category filter changes, still reload
      if (categoryId == null) return;
    }
    try {
      isLoadingProducts.value = true;
      final dbHelper = DatabaseHelper();
      await dbHelper.addSampleProducts();
      List<Product> all = await dbHelper.getProducts();
      if (categoryId != null) {
        all = all.where((p) => p.categoryId == categoryId).toList();
      }
      products.assignAll(all);
      filteredProducts.assignAll(all);
      _productsInitialized = true;
    } catch (e) {
      // ignore for now
    } finally {
      isLoadingProducts.value = false;
    }
  }

  void filterProducts(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredProducts.assignAll(products);
      return;
    }
    final q = query.toLowerCase();
    filteredProducts.assignAll(products.where((p) => p.title.toLowerCase().contains(q) || p.subTitle.toLowerCase().contains(q)).toList());
  }

  void setBannerIndex(int idx) => currentBannerIndex.value = idx;
  void setSelectedCategoryIndex(int idx) => selectedCategoryIndex.value = idx;

  Future<void> loadCategories() async {
    try {
      final dbHelper = DatabaseHelper();
      final all = await dbHelper.getCategories();
      categories.assignAll(all.where((cat) => cat.isActive == 1).toList());
      featuredCategoryIndex.value = categories.indexWhere((cat) => cat.name == 'قسم المنتجات المميزة');
    } catch (e) {
      // ignore errors for now
    } finally {
      isLoadingCategories.value = false;
      // set default selected index
      selectedCategoryIndex.value = featuredCategoryIndex.value ?? 0;
    }
  }

  Future<void> loadFeaturedProducts() async {
    try {
      final dbHelper = DatabaseHelper();
      await dbHelper.addSampleProducts();
      final featuredCategory = await dbHelper.getCategoryByName('قسم المنتجات المميزة');
      if (featuredCategory != null) {
        final allProducts = await dbHelper.getProducts();
        final featured = allProducts.where((p) => p.categoryId == featuredCategory.id).toList();
        featuredProducts.assignAll(featured.take(6).toList());
      } else {
        final products = await dbHelper.getProducts();
        featuredProducts.assignAll(products.take(6).toList());
      }
    } catch (e) {
      // ignore
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    // Initialize AnimationController and Animation for fade effect, moved from HomeScreen
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _fadeController.forward(); // Start the animation

    // Load initial data
    loadCategories();
    loadFeaturedProducts();
  }

  @override
  void onClose() {
    _fadeController.dispose(); // Dispose animation controller
    searchController.dispose();
    super.onClose();
  }
}
