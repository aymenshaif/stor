import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';

class CustomImageDisplay extends StatelessWidget {
  final String imagePath;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final Color? backgroundColor;

  const CustomImageDisplay({
    Key? key, 
    required this.imagePath, 
    this.width, 
    this.height, 
    this.fit, 
    this.backgroundColor
  });

  @override
  Widget build(BuildContext context) {
    // تنسيق موحد للصورة
    Widget imageWidget;

    if (imagePath.startsWith("assets") || imagePath.startsWith("lib")) {
      // 1. صورة من ملفات التطبيق (Asset)
      imageWidget = Image.asset(
        imagePath,
        width: width,
        height: height,
        fit: fit ?? BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
           return _buildErrorWidget();
        },
      );
    } else {
      // 2. صورة من ذاكرة الهاتف (File)
      imageWidget = Image.file(
        File(imagePath),
        width: width,
        height: height,
        fit: fit ?? BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
           return _buildErrorWidget();
        },
      );
    }

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.transparent,
        borderRadius: BorderRadius.circular(10), // تدوير حواف اختياري
      ),
      // ClipRRect لضمان قص الصورة حسب الحواف
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8), 
        child: imageWidget
      ),
    );
  }

  // ودجت الخطأ (تظهر في حال كان مسار الصورة خاطئاً)
  Widget _buildErrorWidget() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: Icon(
        Icons.image_not_supported_outlined,
        color: AppColors.grey,
        size: (width != null && width! > 50) ? 30 : 20,
      ),
    );
  }
}