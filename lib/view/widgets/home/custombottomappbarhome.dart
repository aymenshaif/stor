import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../screens/home/home_controller.dart';

class CustomBottomAppBarHome extends StatelessWidget {
  const CustomBottomAppBarHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: Row(
          children: [
            ...List.generate(controller.listPage.length + 1, ((index) {
              int i = index > 2 ? index - 1 : index;
              return index == 2
                  ? const Spacer() // مسافة فارغة في الوسط للزر العائم (إذا أردنا إضافته لاحقاً)
                  : Expanded(
                      child: MaterialButton(
                        onPressed: () {
                          controller.changePage(i);
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              controller.iconbottomappbar[i],
                              color: controller.currentBodyIndex == i
                                  ? AppColors.primary // النشط أزرق ملكي
                                  : AppColors.grey,   // غير النشط رمادي
                            ),
                            Text(
                              controller.titlebottomappbar[i].tr,
                              style: TextStyle(
                                fontSize: 12,
                                color: controller.currentBodyIndex == i
                                  ? AppColors.primary 
                                  : AppColors.grey
                              ),
                            )
                          ],
                        ),
                      ),
                    );
            }))
          ],
        ),
      ),
    );
  }
}