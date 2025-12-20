import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import '../constanes/constans.dart';
import '../models/product.dart';
import '../models/category.dart';
import '../controllers/edit_product_controller.dart';

class EditProductScreen extends StatelessWidget {
  final Product product;
  EditProductScreen({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final EditProductController _ctrl = Get.put(EditProductController(product));
    return Scaffold(
      appBar: AppBar(
        title: const Text('تعديل المنتج'),
        backgroundColor: kPrimaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Form(
          key: GlobalKey<FormState>(),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // عرض الصورة الحالية
                Obx(() {
                  final path = _ctrl.imageController.text;
                  return Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: path.startsWith('assets/')
                        ? Image.asset(path, fit: BoxFit.cover)
                        : Image.file(File(path), fit: BoxFit.cover),
                  );
                }),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _ctrl.titleController,
                  decoration: InputDecoration(
                    labelText: 'العنوان',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال العنوان';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _ctrl.subTitleController,
                  decoration: InputDecoration(
                    labelText: 'العنوان الفرعي',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال العنوان الفرعي';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _ctrl.priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'السعر',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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
                const SizedBox(height: 15),
                TextFormField(
                  controller: _ctrl.descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: 'الوصف',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال الوصف';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _ctrl.imageController,
                  decoration: InputDecoration(
                    labelText: 'مسار الصورة',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال مسار الصورة';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                // حقل الفئة
                Obx(() {
                  if (_ctrl.isLoadingCategories.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return DropdownButtonFormField<Category>(
                    value: _ctrl.selectedCategory.value,
                    decoration: InputDecoration(
                      labelText: 'الفئة',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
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
                const SizedBox(height: 30),
                Obx(() => _ctrl.isSubmitting.value
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () async {
                          final ok = await _ctrl.updateProduct();
                          if (ok) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم تحديث المنتج بنجاح')));
                            Get.back(result: true);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('حدث خطأ أثناء التحديث')));
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'تحديث المنتج',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
