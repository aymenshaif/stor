import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constanes/constans.dart';
import '../controllers/offer_controller.dart';

class AddOfferScreen extends StatelessWidget {
  AddOfferScreen({Key? key}) : super(key: key);

  final _formKey = GlobalKey<FormState>();
  final OfferController _ctrl = Get.find<OfferController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إضافة عرض', style: kAppBarTitle),
        backgroundColor: kPrimaryColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(kDefaultPadding),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _ctrl.titleController,
                  decoration: InputDecoration(
                    labelText: 'عنوان العرض',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? 'يرجى إدخال عنوان العرض' : null,
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _ctrl.descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: 'وصف العرض',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? 'يرجى إدخال وصف العرض' : null,
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _ctrl.discountController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'نسبة التخفيض (%)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'يرجى إدخال نسبة التخفيض';
                    if (double.tryParse(value) == null) return 'يرجى إدخال رقم صحيح';
                    return null;
                  },
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _ctrl.durationController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'مدة العرض (بالأيام)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'يرجى إدخال مدة العرض';
                    if (int.tryParse(value) == null) return 'يرجى إدخال رقم صحيح';
                    return null;
                  },
                ),
                SizedBox(height: 15),
                GestureDetector(
                  onTap: () => _ctrl.pickImage(),
                  child: Obx(() {
                    final path = _ctrl.imagePath.value;
                    return Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey),
                        color: Colors.grey[200],
                      ),
                      child: path == null
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo, size: 40, color: Colors.grey[700]),
                                  SizedBox(height: 8),
                                  Text('اضغط لإضافة صورة', style: kHintText.copyWith(color: Colors.grey[700])),
                                ],
                              ),
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                File(path),
                                fit: BoxFit.cover,
                              ),
                            ),
                    );
                  }),
                ),
                SizedBox(height: 30),
                Obx(() => SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _ctrl.isSubmitting.value ? null : () => _ctrl.submitOffer(_formKey),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryColor,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _ctrl.isSubmitting.value ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : Text('إضافة العرض', style: kButtonText),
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
