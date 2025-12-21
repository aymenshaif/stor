import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../constanes/constans.dart';
import '../home/prodect_card.dart';
import '../../screens/detales_screen.dart';
import '../../models/product.dart';
import '../../controllers/home_controller.dart';

class HomeBody extends StatelessWidget {
  final int? categoryId;

  HomeBody({super.key, this.categoryId});

  @override
  Widget build(BuildContext context) {
    final HomeController _ctrl = Get.put(HomeController());

    // ensure products loaded once after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ctrl.loadProducts(categoryId: categoryId);
    });

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          SizedBox(height: kDefaultPadding / 2),
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 0.0),
                  decoration: BoxDecoration(
                    color: kBackgroundColor,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                  ),
                  child: Obx(() {
                    if (_ctrl.isLoadingProducts.value) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (_ctrl.products.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.inventory_2, size: 64, color: Colors.grey),
                            const SizedBox(height: 16),
                            const Text('لا توجد منتجات متاحة', style: TextStyle(fontSize: 18)),
                            const SizedBox(height: 8),
                            const Text('اضغط على زر التحديث أو أضف منتجات جديدة'),
                            const SizedBox(height: 20),
                            ElevatedButton(onPressed: () => _ctrl.loadProducts(categoryId: categoryId), child: const Text('تحديث القائمة')),
                          ],
                        ),
                      );
                    }
                    if (_ctrl.filteredProducts.isEmpty && _ctrl.searchQuery.value.isNotEmpty) {
                      return Center(
                        child: Column(
                          children: const [
                            Icon(Icons.search_off, size: 64, color: Colors.grey),
                            SizedBox(height: 16),
                            Text('لا توجد نتائج للبحث', style: TextStyle(fontSize: 18)),
                            SizedBox(height: 8),
                            Text('جرب كلمات بحث أخرى'),
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                ),

                RefreshIndicator(
                  onRefresh: () async => await _ctrl.loadProducts(categoryId: categoryId),
                  child: Obx(() {
                    return ListView.builder(
                      padding: const EdgeInsets.only(top: 0),
                      itemCount: _ctrl.filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = _ctrl.filteredProducts[index];
                        return ProdectCard(
                          itemIndex: index,
                          prodect: product,
                          prass: () {
                            Get.to(() => DetalesScreen(prodect: product)); // Replaced Navigator.push with Get.to() for GetX navigation
                          },
                        ).animate().fadeIn(duration: 600.ms, delay: (index * 100).ms).slideY(begin: 0.2, end: 0);
                      },
                    );
                  }),
                ),

                // Search Bar
                Positioned(
                  top: 0,
                  left: 16,
                  right: 16,
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
                      ],
                    ),
                    child: TextField(
                      controller: _ctrl.searchController,
                      textDirection: TextDirection.rtl,
                      onChanged: _ctrl.filterProducts,
                      decoration: InputDecoration(
                        hintText: 'البحث عن المنتجات...',
                        hintStyle: TextStyle(color: kTextLightColor),
                        prefixIcon: Icon(Icons.search, color: kPrimaryColor),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                      ),
                    ),
                  ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

}
