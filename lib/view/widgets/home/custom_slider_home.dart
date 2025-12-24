import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../screens/home/home_controller.dart'; // أو هذا المسار حسب ترتيب مجلداتك

class CustomHomeSlider extends GetView<HomeControllerImp> {
  const CustomHomeSlider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (controller.ads.isEmpty) {
      return const SizedBox(); // إذا لم تكن هناك إعلانات، لا تعرض شيئاً
    }
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      child: CarouselSlider.builder(
        itemCount: controller.ads.length,
        itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
          final ad = controller.ads[itemIndex];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              color: AppColors.primary, 
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                // خلفية جمالية
                Positioned(
                  top: -20,
                  right: -20,
                  child: Container(
                    height: 160,
                    width: 160,
                    decoration: BoxDecoration(
                        color: AppColors.secondary.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(160)),
                  ),
                ),
                // النصوص
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        ad.title!,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        width: 180, // تحديد العرض لكي لا يغطي على الصورة
                        child: Text(
                          ad.description!,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                // الصورة
                Positioned(
                   bottom: 10,
                   right: Get.locale?.languageCode == "ar" ? null : 10, // عكس الاتجاه حسب اللغة
                   left: Get.locale?.languageCode == "ar" ? 10 : null,
                   child: Image.asset(
                     ad.image!, 
                     height: 100, 
                     fit: BoxFit.contain,
                     errorBuilder: (c,o,s)=> const SizedBox(),
                   ) 
                )
              ],
            ),
          );
        },
        options: CarouselOptions(
          height: 160,
          autoPlay: true, // تشغيل تلقائي
          autoPlayInterval: const Duration(seconds: 4), // كل 4 ثواني
          enlargeCenterPage: true, // تكبير العنصر الأوسط
          viewportFraction: 0.9, // نسبة العرض من الشاشة
          aspectRatio: 2.0,
        ),
      ),
    );
  }
}