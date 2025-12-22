import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/home/product_card.dart';
import '../../../data/models/product_model.dart';
import '../../widgets/home/custom_banner_home.dart';
import '../../widgets/home/custom_search_bar.dart';
import '../../widgets/home/list_categories_home.dart';
import '../../widgets/home/list_products_home.dart';
import 'home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.find<HomeControllerImp>(); // التأكد من وجود الكونترولر
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: ListView(
        children: [
          // 1. شريط البحث
          GetBuilder<HomeControllerImp>(
            builder: (controller) => CustomSearchBar(
              mycontroller: controller.searchController!,
              onChanged: (val) {
                controller.checkSearch(val);
              },
              titleappbar: "search".tr,
              onPressedIcon: () {},
              onPressedSearch: () {
                controller.onSearchItems();
              },
            )
          ),
          
          // منطق عرض البحث أو الصفحة الرئيسية
          GetBuilder<HomeControllerImp>(
            builder: (controller) => 
            // إذا كان يبحث -> اعرض نتائج البحث
            controller.isSearch 
            ? ListItemsSearch(listdatamodel: controller.listDataSearch) // ويدجت سنعرفها بالأسفل
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. البانر الإعلاني (إذا وجد إعلانات)
                  if(controller.ads.isNotEmpty)
                    CustomBannerHome(
                      title: controller.ads[0].title!, 
                      body: controller.ads[0].description!, 
                      image: controller.ads[0].image!
                    ),
                  
                  // 3. عنوان الأقسام
                  const CustomTitleHome(title: "categories"),
                  
                  // 4. قائمة الأقسام
                  const ListCategoriesHome(),
                  
                  // 5. عنوان المنتجات
                  const CustomTitleHome(title: "new_arrivals"),
                  
                  // 6. شبكة المنتجات
                  const ListProductsHome(),
                ],
              )
          )
        ],
      ),
    );
  }
}

// ويدجت بسيطة للعناوين
class CustomTitleHome extends StatelessWidget {
  final String title;
  const CustomTitleHome({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title.tr,
          style: const TextStyle(
              fontSize: 20,
              color: AppColors.primary,
              fontWeight: FontWeight.bold)),
    );
  }
}

// ويدجت لعرض نتائج البحث


class ListItemsSearch extends StatelessWidget {
  final List<ProductModel> listdatamodel;
  const ListItemsSearch({Key? key, required this.listdatamodel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (listdatamodel.isEmpty) {
      return const Center(child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Text("لا توجد نتائج"),
      ));
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: listdatamodel.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, childAspectRatio: 0.7),
      itemBuilder: (context, index) {
        return ProductCard(
          productModel: listdatamodel[index],
          onTap: () {
             // الذهاب للتفاصيل
             Get.toNamed('/productDetails', arguments: {"productModel": listdatamodel[index]});
          },
        );
      },
    );
  }
}