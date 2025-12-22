import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class CustomBannerHome extends StatelessWidget {
  final String title;
  final String body;
  final String image; // مسار الصورة (asset)

  const CustomBannerHome(
      {Key? key, required this.title, required this.body, required this.image})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      child: Stack(children: [
        Container(
          alignment: Alignment.center,
          height: 150,
          decoration: BoxDecoration(
              color: AppColors.primary, // الأزرق الملكي
              borderRadius: BorderRadius.circular(20)),
          child: ListTile(
            title: Text(title,
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            subtitle: Text(body,
                style: const TextStyle(color: Colors.white, fontSize: 16)),
          ),
        ),
        // الدائرة الجمالية الخلفية
        Positioned(
          top: -20,
          right: -20, // غيرنا الاتجاه ليتناسب مع العربية والانجليزية لاحقاً بـ Directionality
          child: Container(
            height: 160,
            width: 160,
            decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.3), // الأصفر الذهبي شفاف
                borderRadius: BorderRadius.circular(160)),
          ),
        ),
        // صورة الإعلان (إذا كانت متوفرة)
        Positioned(
           bottom: 10,
           left: 10,
           child: Image.asset(image, height: 100, errorBuilder: (c,o,s)=> const SizedBox()) // في حالة الخطأ لا تعرض شيء
        )
      ]),
    );
  }
}