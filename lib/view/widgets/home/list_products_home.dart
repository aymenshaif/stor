import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../screens/home/home_controller.dart';
import 'product_card.dart';

class ListProductsHome extends GetView<HomeControllerImp> {
  const ListProductsHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {


    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          childAspectRatio: 0.7, // نسبة العرض للارتفاع المناسبة للبطاقة الجديدة
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
      ), 
      itemBuilder: (BuildContext context, int index) {
        ProductModel product = controller.products[index];
        
        return ProductCard(
          productModel: product,
          onTap: () {
            controller.goToProductDetails(product);
          },
    
        );
      },
    );
  }
}