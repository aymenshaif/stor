import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../data/database/sqldb.dart';
import '../../../../data/models/product_model.dart';
import '../../../../data/models/category_model.dart';

class AdminProductsController extends GetxController {
  SqlDb sqlDb = SqlDb();
  StatusRequest statusRequest = StatusRequest.none;

  // القوائم
  List<ProductModel> products = [];
  List<CategoryModel> categories = [];
  
  // للتحكم في القائمة المنسدلة (Dropdown)
  List<DropdownMenuItem<int>> dropdownList = [];
  int? selectedCatId; 

  // متحكمات الحقول (Form Controllers)
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  
  TextEditingController nameAr = TextEditingController();
  TextEditingController nameEn = TextEditingController();
  TextEditingController descAr = TextEditingController();
  TextEditingController descEn = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController discountPrice = TextEditingController();
  TextEditingController image = TextEditingController();

  // Checkboxes
  bool isFeatured = false;
  bool isDiscount = false;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  // 1. جلب البيانات (الأقسام + المنتجات)
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    // أ) جلب الأقسام لتجهيز الـ Dropdown
    var catData = await sqlDb.readData("SELECT * FROM categories");
    categories.clear();
    dropdownList.clear();
    for (var item in catData) {
      CategoryModel cat = CategoryModel.fromJson(item);
      categories.add(cat);
      // تجهيز عنصر القائمة المنسدلة
      dropdownList.add(DropdownMenuItem(
        value: cat.id,
        child: Text("${cat.nameAr} / ${cat.nameEn}"),
      ));
    }

    // ب) جلب المنتجات
    var prodData = await sqlDb.readData("SELECT * FROM products");
    products.clear();
    for (var item in prodData) {
      products.add(ProductModel.fromJson(item));
    }

    statusRequest = StatusRequest.success;
    update();
  }

  // 2. إضافة منتج جديد
  addData() async {
    if (formKey.currentState!.validate()) {
      if (selectedCatId == null) {
        Get.snackbar("تنبيه", "يرجى اختيار القسم");
        return;
      }

      statusRequest = StatusRequest.loading;
      update();

      String img = image.text.isEmpty ? "assets/images/store/mobile.png" : image.text;
      int feat = isFeatured ? 1 : 0;
      int disc = isDiscount ? 1 : 0;
      double pr = double.parse(price.text);
      double? discPr = discountPrice.text.isNotEmpty ? double.parse(discountPrice.text) : 0.0;

      await sqlDb.insertData('''
        INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_discount, discount_price, is_featured)
        VALUES ($selectedCatId, '${nameAr.text}', '${nameEn.text}', '${descAr.text}', '${descEn.text}', '$img', $pr, $disc, $discPr, $feat)
      ''');

      getData();
      Get.back(); // إغلاق الصفحة
      Get.snackbar("نجاح", "تم إضافة المنتج بنجاح");
    }
  }

  // 3. تعديل منتج
  editData(int id) async {
    if (formKey.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();

      String img = image.text;
      int feat = isFeatured ? 1 : 0;
      int disc = isDiscount ? 1 : 0;
      double pr = double.parse(price.text);
      double? discPr = discountPrice.text.isNotEmpty ? double.parse(discountPrice.text) : 0.0;

      await sqlDb.updateData('''
        UPDATE products 
        SET cat_id = $selectedCatId,
            name_ar = '${nameAr.text}',
            name_en = '${nameEn.text}',
            description_ar = '${descAr.text}',
            description_en = '${descEn.text}',
            image = '$img',
            price = $pr,
            is_discount = $disc,
            discount_price = $discPr,
            is_featured = $feat
        WHERE id = $id
      ''');

      getData();
      Get.back();
      Get.snackbar("نجاح", "تم تعديل المنتج بنجاح");
    }
  }

  // 4. حذف منتج
  deleteData(int id) async {
    await sqlDb.deleteData("DELETE FROM products WHERE id = $id");
    getData();
  }

  // 5. الانتقال لصفحة الإضافة
  goToAdd() {
    clearFields();
    Get.toNamed(AppRoutes.adminAddProduct); // سنعرف هذا المسار
  }

  // 6. الانتقال لصفحة التعديل (مع ملء البيانات)
  goToEdit(ProductModel model) {
    nameAr.text = model.nameAr!;
    nameEn.text = model.nameEn!;
    descAr.text = model.descriptionAr!;
    descEn.text = model.descriptionEn!;
    price.text = model.price.toString();
    image.text = model.image!;
    
    isFeatured = model.isFeatured == 1;
    isDiscount = model.isDiscount == 1;
    if(model.isDiscount == 1) {
      discountPrice.text = model.discountPrice.toString();
    }
    
    selectedCatId = model.catId;
    
    // تمرير الموديل للصفحة القادمة لنعرف أننا في وضع تعديل
    Get.toNamed(AppRoutes.adminAddProduct, arguments: {"product": model});
  }

  // تنظيف الحقول
  clearFields() {
    nameAr.clear();
    nameEn.clear();
    descAr.clear();
    descEn.clear();
    price.clear();
    discountPrice.clear();
    image.clear();
    selectedCatId = null;
    isFeatured = false;
    isDiscount = false;
  }

  // تحديث حالة الـ Checkbox
  changeFeatured(bool val) {
    isFeatured = val;
    update();
  }
  
  changeDiscount(bool val) {
    isDiscount = val;
    update();
  }

  changeCat(int? val) {
    selectedCatId = val;
    update();
  }
}