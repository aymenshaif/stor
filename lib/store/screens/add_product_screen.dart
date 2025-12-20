// lib/screens/add_product_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../models/product.dart';
import '../models/category.dart';
import '../database/database_helper_merged.dart';
import '../constanes/constans.dart';
import '../controllers/add_product_controller.dart';

class AddProductScreen extends StatelessWidget {
  AddProductScreen({super.key});

  final AddProductController _ctrl = Get.put(AddProductController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة منتج جديد'),
      ),
      body: Container(
        color: kBackgroundColor,
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // حقل اختيار الصورة

                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (BuildContext context) {
                        return SafeArea(
                          child: Wrap(
                            children: [
                              ListTile(
                                leading: Icon(Icons.photo_library, color: kPrimaryColor),
                                title: Text('اختيار من المعرض'),
                                onTap: () {
                                  Navigator.pop(context);
                                  _ctrl.pickImage(ImageSource.gallery);
                                },
                              ),
                              ListTile(
                                leading: Icon(Icons.camera_alt, color: kPrimaryColor),
                                title: Text('التقاط صورة'),
                                onTap: () {
                                  Navigator.pop(context);
                                  _ctrl.pickImage(ImageSource.camera);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: Obx(() {
                    final path = _ctrl.imagePath.value;
                    return Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: kBlueColor,
                          width: 2,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: path == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_photo_alternate, size: 50, color: kBlueColor),
                                const SizedBox(height: 10),
                                Text('اضغط لإضافة صورة المنتج', style: TextStyle(color: kTextLightColor)),
                              ],
                            )
                          : Image.file(File(path), fit: BoxFit.cover),
                    );
                  }),
                ),
                const SizedBox(height: 20),

                // حقل عنوان المنتج
                TextFormField(
                  controller: _ctrl.titleController,
                  decoration: InputDecoration(
                    labelText: 'عنوان المنتج',
                    labelStyle: TextStyle(color: kTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: kBlueColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: kPrimaryColor, width: 2),
                    ),
                    prefixIcon: Icon(Icons.title, color: kBlueColor),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال عنوان المنتج';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                // حقل الوصف الفرعي
                TextFormField(
                  controller: _ctrl.subTitleController,
                  decoration: InputDecoration(
                    labelText: 'الوصف الفرعي',
                    labelStyle: TextStyle(color: kTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: kBlueColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: kPrimaryColor, width: 2),
                    ),
                    prefixIcon: Icon(Icons.subtitles, color: kBlueColor),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال الوصف الفرعي';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),

                // حقل السعر
                TextFormField(
                  controller: _ctrl.priceController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: 'السعر',
                    labelStyle: TextStyle(color: kTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: kBlueColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: kPrimaryColor, width: 2),
                    ),
                    prefixIcon: Icon(Icons.attach_money, color: kBlueColor),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال السعر';
                    }
                    if (double.tryParse(value) == null) {
                      return 'يرجى إدخال سعر صحيح';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),

                // حقل الوصف
                TextFormField(
                  controller: _ctrl.descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: 'الوصف الكامل',
                    labelStyle: TextStyle(color: kTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: kBlueColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: kPrimaryColor, width: 2),
                    ),
                    alignLabelWithHint: true,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال الوصف الكامل';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),

                // حقل الفئة
                Obx(() {
                  if (_ctrl.isLoadingCategories.value) return const Center(child: CircularProgressIndicator());
                  return DropdownButtonFormField<Category>(
                    value: _ctrl.selectedCategory.value,
                        decoration: InputDecoration(
                          labelText: 'الفئة',
                          labelStyle: TextStyle(color: kTextColor),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: kBlueColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: kPrimaryColor, width: 2),
                          ),
                          prefixIcon: Icon(Icons.category, color: kBlueColor),
                        ),
                        items: _ctrl.categories.map((category) {
                          return DropdownMenuItem<Category>(
                            value: category,
                            child: Text(category.name),
                          );
                        }).toList(),
                        onChanged: (Category? newValue) {
                          _ctrl.selectedCategory.value = newValue;
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'يرجى اختيار الفئة';
                          }
                          return null;
                        },
                      );
                  }),
                const SizedBox(height: 25),

                // زر الإضافة
                ElevatedButton(
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) return;
                    final ok = await _ctrl.submit();
                    if (ok) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إضافة المنتج بنجاح')));
                      Get.back(result: true);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('حدث خطأ أثناء الإضافة')));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  child: Text(
                    'إضافة المنتج',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Stateless widget - controller disposes itself
}