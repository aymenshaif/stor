import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constanes/constans.dart';
import '../widgets/detales_screen/detales_body.dart';

// Converted to StatelessWidget to eliminate StatefulWidget and use GetX navigation
class DetalesScreen extends StatelessWidget {
  const DetalesScreen({super.key, this.prodect});
  final prodect;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        leading: IconButton(
          padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
          onPressed: () {
            Get.back(); // Replaced Navigator.pop with Get.back() for GetX navigation
          },
          icon: Icon(Icons.arrow_back, color: kPrimaryColor),
        ),
        title: Text('رجوع', style: Theme.of(context).textTheme.bodyMedium),
      ),
      body: DetalesBody(prodect: prodect),
    );
  }
}


