import 'dart:io'; // مهم للتعامل مع الملفات
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart'; // المكتبة الجديدة
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../data/database/sqldb.dart';
import '../../../../data/models/product_model.dart';
import '../../../../data/models/category_model.dart';

class AdminProductsController extends GetxController {
  SqlDb sqlDb = SqlDb();
  StatusRequest statusRequest = StatusRequest.none;

  List<ProductModel> products = [];
  List<CategoryModel> categories = [];
  List<DropdownMenuItem<int>> dropdownList = [];
  
  // متغيرات الفورم
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController nameAr = TextEditingController();
  TextEditingController nameEn = TextEditingController();
  TextEditingController descAr = TextEditingController();
  TextEditingController descEn = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController discountPrice = TextEditingController();
  
  // لاحظ: لم نعد بحاجة لـ imageController لأننا سنستخدم File
  // TextEditingController image = TextEditingController(); 

  int? selectedCatId; 
  bool isFeatured = false;
  bool isDiscount = false;

  // --- متغيرات الصورة الجديدة ---
  File? file; // لحفظ الملف المختار
  String? currentImageUrl; // لحفظ رابط الصورة القديم في حالة التعديل

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  // دالة اختيار الصورة
  chooseImage() async {
    final ImagePicker picker = ImagePicker();
    // اختيار صورة من المعرض
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      file = File(image.path); // تحويلها لملف
      update(); // تحديث الشاشة لعرض الصورة المختارة
    }
  }

  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var catData = await sqlDb.readData("SELECT * FROM categories");
    categories.clear();
    dropdownList.clear();
    for (var item in catData) {
      CategoryModel cat = CategoryModel.fromJson(item as Map<String, dynamic>); // تصحيح
      categories.add(cat);
      dropdownList.add(DropdownMenuItem(
        value: cat.id,
        child: Text("${cat.nameAr} / ${cat.nameEn}"),
      ));
    }

    var prodData = await sqlDb.readData("SELECT * FROM products");
    products.clear();
    for (var item in prodData) {
      products.add(ProductModel.fromJson(item as Map<String, dynamic>)); // تصحيح
    }

    statusRequest = StatusRequest.success;
    update();
  }

  addData() async {
    if (formKey.currentState!.validate()) {
      if (selectedCatId == null) return Get.snackbar("تنبيه", "اختر القسم");
      if (file == null) return Get.snackbar("تنبيه", "يرجى اختيار صورة للمنتج");

      statusRequest = StatusRequest.loading;
      update();

      // مسار الصورة هو مسار الملف في الهاتف
      String imgPath = file!.path; 
      
      int feat = isFeatured ? 1 : 0;
      int disc = isDiscount ? 1 : 0;
      double pr = double.parse(price.text);
      double? discPr = discountPrice.text.isNotEmpty ? double.parse(discountPrice.text) : 0.0;

      await sqlDb.insertData('''
        INSERT INTO products (cat_id, name_ar, name_en, description_ar, description_en, image, price, is_discount, discount_price, is_featured)
        VALUES ($selectedCatId, '${nameAr.text}', '${nameEn.text}', '${descAr.text}', '${descEn.text}', '$imgPath', $pr, $disc, $discPr, $feat)
      ''');

      getData();
      Get.back();
      Get.snackbar("نجاح", "تم إضافة المنتج");
    }
  }

  editData(int id) async {
    if (formKey.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();

      // إذا اختار ملف جديد نأخذ مساره، وإلا نستخدم القديم
      String imgPath = file != null ? file!.path : currentImageUrl!;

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
            image = '$imgPath',
            price = $pr,
            is_discount = $disc,
            discount_price = $discPr,
            is_featured = $feat
        WHERE id = $id
      ''');

      getData();
      Get.back();
      Get.snackbar("نجاح", "تم تعديل المنتج");
    }
  }
  
  deleteData(int id) async {
    await sqlDb.deleteData("DELETE FROM products WHERE id = $id");
    getData();
  }

  goToAdd() {
    clearFields();
    Get.toNamed(AppRoutes.adminAddProduct);
  }

  goToEdit(ProductModel model) {
    nameAr.text = model.nameAr!;
    nameEn.text = model.nameEn!;
    descAr.text = model.descriptionAr!;
    descEn.text = model.descriptionEn!;
    price.text = model.price.toString();
    
    // حفظ الصورة القديمة
    currentImageUrl = model.image!;
    file = null; // تصفير الملف الجديد

    isFeatured = model.isFeatured == 1;
    isDiscount = model.isDiscount == 1;
    if(model.isDiscount == 1) {
      discountPrice.text = model.discountPrice.toString();
    }
    
    selectedCatId = model.catId;
    Get.toNamed(AppRoutes.adminAddProduct, arguments: {"product": model});
  }

  clearFields() {
    nameAr.clear();
    nameEn.clear();
    descAr.clear();
    descEn.clear();
    price.clear();
    discountPrice.clear();
    file = null; // تصفير الصورة
    currentImageUrl = null;
    selectedCatId = null;
    isFeatured = false;
    isDiscount = false;
  }
  
  changeFeatured(bool val) { isFeatured = val; update(); }
  changeDiscount(bool val) { isDiscount = val; update(); }
  changeCat(int? val) { selectedCatId = val; update(); }
}