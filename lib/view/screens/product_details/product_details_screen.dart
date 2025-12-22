// Product details screen
import 'package:aymen/view/screens/product_details/price_and_count.dart';
import 'package:aymen/view/screens/product_details/top_product_page_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import 'details_controller.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حقن الكونترولر
    DetailsControllerImp controller = Get.put(DetailsControllerImp());
    
    return Scaffold(
        backgroundColor: AppColors.backgroundLight,
        // زر الرجوع الشفاف في الأعلى
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.arrow_back, color: Colors.white), // أيقونة بيضاء لتظهر فوق الأزرق
          ),
        ),
        
        // زر "إضافة للسلة" العائم في الأسفل
        bottomNavigationBar: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          height: 50,
          child: MaterialButton(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              color: AppColors.secondary, // الأصفر الذهبي
              onPressed: () {
                controller.addToCart();
              },
              child: Text(
                "add_to_cart".tr,
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
              )),
        ),
        
        body: ListView(children: [
          // 1. الجزء العلوي (الصورة والخلفية)
          const TopProductPageDetails(),
          const SizedBox(height: 100), // مسافة لدفع المحتوى لأسفل الصورة
          
          // 2. حاوية التفاصيل
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              // تدوير الحواف العلوية فقط
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), 
                  topRight: Radius.circular(30)
              ),
              boxShadow: [
                 BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))
              ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // العنوان
                Text(
                  Get.locale?.languageCode == "ar" 
                      ? controller.productModel.nameAr! 
                      : controller.productModel.nameEn!,
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        color: AppColors.primary, 
                        fontSize: 26 // تكبير الخط
                      ),
                ),
                const SizedBox(height: 10),
                
                // السعر والعداد
                GetBuilder<DetailsControllerImp>(
                    builder: (controller) => PriceAndCount(
                        onAdd: () {
                          controller.add();
                        },
                        onRemove: () {
                          controller.remove();
                        },
                        price: "${controller.productModel.price}",
                        count: "${controller.countItems}")),
                
                const SizedBox(height: 20),
                
                // الوصف
                Text(
                  "description".tr, // كلمة "الوصف" من ملف الترجمة
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      color: AppColors.primary, 
                      fontSize: 20, 
                      fontWeight: FontWeight.bold
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  Get.locale?.languageCode == "ar" 
                      ? controller.productModel.descriptionAr! 
                      : controller.productModel.descriptionEn!,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: AppColors.textSecondaryLight,
                    height: 1.5 // تباعد الأسطر للقراءة المريحة
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // (اختياري) يمكنك إضافة خصائص أخرى هنا مثل الألوان
                // Text("Colors", style: ...),
                // ...
              ],
            ),
          )
        ]));
  }
}