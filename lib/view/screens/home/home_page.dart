import 'package:aymen/data/models/product_model.dart';
import 'package:aymen/view/widgets/home/product_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/home/custom_slider_home.dart';
import '../../widgets/home/custom_search_bar.dart';
import '../../widgets/home/list_categories_home.dart';
import '../../widgets/home/list_products_home.dart';
import 'home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.find<HomeControllerImp>(); 
    
    return Scaffold(
      // 1. App Bar مع عنوان مترجم
      appBar: AppBar(
        title: Text(
          "app_name".tr, // <--- تم التعديل: يعتمد على ملف اللغة الآن
          style: const TextStyle(
            color: AppColors.primary, 
            fontWeight: FontWeight.bold,
            fontFamily: "sans"
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: (){}, 
            icon: const Icon(Icons.notifications_active_outlined, color: AppColors.grey)
          )
        ],
      ),
      
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListView(
          children: [
            // 2. شريط البحث
            GetBuilder<HomeControllerImp>(
              builder: (controller) => CustomSearchBar(
                mycontroller: controller.searchController!,
                onChanged: (val) {
                  controller.checkSearch(val);
                },
                titleappbar: "search".tr, // مترجم
                onPressedSearch: () {
                  controller.onSearchItems();
                },
              )
            ),
            
            GetBuilder<HomeControllerImp>(
              builder: (controller) => 
              controller.isSearch 
              // تأكد أن ListItemsSearch مستوردة أو معرفة في الملف
              ? ListItemsSearch(listdatamodel: controller.listDataSearch)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 3. السلايدر المتحرك
                     CustomHomeSlider(), 
                    
                    // عناوين الأقسام (تعتمد على الترجمة داخل الويدجت)
                    CustomTitleHome(title: "categories".tr), 
                     ListCategoriesHome(),
                    
                    // عناوين المنتجات (تم تعديل المفتاح ليكون new_arrivals بدلاً من new arrivals لضمان التوافق)
                     CustomTitleHome(title: "new_arrivals".tr), 
                     ListProductsHome(),
                  ],
                )
            )
          ],
        ),
      ),
    );
  }
}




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

// وأيضاً تأكد من وجود كلاس CustomTitleHome إذا لم يكن مستورداً
class CustomTitleHome extends StatelessWidget {
  final String title;
  const CustomTitleHome({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title.tr, // الترجمة تتم هنا
          style: const TextStyle(
              fontSize: 20,
              color: AppColors.primary,
              fontWeight: FontWeight.bold)),
    );
  }
}