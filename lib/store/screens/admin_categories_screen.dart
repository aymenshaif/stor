import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/category.dart';
import '../constanes/constans.dart';
import '../controllers/admin_categories_controller.dart';

class AdminCategoriesScreen extends StatefulWidget {
  const AdminCategoriesScreen({super.key});

  @override
  _AdminCategoriesScreenState createState() => _AdminCategoriesScreenState();
}

class _AdminCategoriesScreenState extends State<AdminCategoriesScreen> {
  final AdminCategoriesController _ctrl = Get.find<AdminCategoriesController>();

  @override
  void initState() {
    super.initState();
    _ctrl.loadCategories();
  }

  Future<void> _addCategory() async {
    final result = await showDialog<Category>(
      context: context,
      builder: (context) => _CategoryDialog(),
    );

    if (result != null) {
      try {
        await _ctrl.insertCategory(result);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تم إضافة القسم بنجاح')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ في إضافة القسم: $e')),
        );
      }
    }
  }

  Future<void> _editCategory(Category category) async {
    final result = await showDialog<Category>(
      context: context,
      builder: (context) => _CategoryDialog(category: category),
    );

    if (result != null) {
      try {
        await _ctrl.updateCategory(result);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تم تحديث القسم بنجاح')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ في تحديث القسم: $e')),
        );
      }
    }
  }

  Future<void> _deleteCategory(Category category) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف قسم "${category.name}"؟\n\nسيتم حذف جميع المنتجات المرتبطة بهذا القسم أيضاً.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('حذف'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await _ctrl.deleteCategory(category.id!);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تم حذف القسم بنجاح')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ في حذف القسم: $e')),
        );
      }
    }
  }

  Future<void> _toggleCategoryStatus(Category category) async {
    try {
      final updatedCategory = Category(
        id: category.id,
        name: category.name,
        image: category.image,
        isActive: category.isActive == 1 ? 0 : 1,
      );

      await _ctrl.updateCategory(updatedCategory);

      final statusText = updatedCategory.isActive == 1 ? 'تفعيل' : 'إلغاء تفعيل';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم $statusText القسم بنجاح')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ في تحديث حالة القسم: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إدارة الأقسام', style: kAppBarTitle),
        backgroundColor: kPrimaryColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _addCategory,
            tooltip: 'إضافة قسم جديد',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kPrimaryColor.withOpacity(0.1), kBackgroundColor],
          ),
        ),
        child: Obx(() {
          if (_ctrl.isLoading.value) return Center(child: CircularProgressIndicator());
          if (_ctrl.categories.isEmpty) return _buildEmptyState();
          return _buildCategoriesList();
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addCategory,
        backgroundColor: kPrimaryColor,
        child: Icon(Icons.add),
        tooltip: 'إضافة قسم جديد',
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.category,
            size: 80,
            color: kTextLightColor,
          ),
          SizedBox(height: 16),
          Text(
            'لا توجد أقسام',
            style: kHeadlineMedium,
          ),
          SizedBox(height: 8),
          Text(
            'اضغط على الزر لإضافة قسم جديد',
            style: kBodyLarge.copyWith(color: kTextLightColor),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesList() {
    return ListView.builder(
      padding: EdgeInsets.all(kDefaultPadding),
      itemCount: _ctrl.categories.length,
      itemBuilder: (context, index) {
        final category = _ctrl.categories[index];
        return Card(
          elevation: 4,
          margin: EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: category.isActive == 1 ? kPrimaryColor : Colors.grey,
              child: Icon(
                Icons.category,
                color: Colors.white,
              ),
            ),
            title: Text(
              category.name,
              style: kTitleMedium.copyWith(
                decoration: category.isActive == 0
                    ? TextDecoration.lineThrough
                    : null,
                color: category.isActive == 0 ? kTextLightColor : kTextColor,
              ),
            ),
            subtitle: Text(
              category.isActive == 1 ? 'نشط' : 'غير نشط',
              style: kBodyMedium.copyWith(
                color: category.isActive == 1 ? Colors.green : Colors.red,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    category.isActive == 1 ? Icons.visibility_off : Icons.visibility,
                    color: category.isActive == 1 ? Colors.orange : Colors.green,
                  ),
                  onPressed: () => _toggleCategoryStatus(category),
                  tooltip: category.isActive == 1 ? 'إلغاء التفعيل' : 'تفعيل',
                ),
                IconButton(
                  icon: Icon(Icons.edit, color: kBlueColor),
                  onPressed: () => _editCategory(category),
                  tooltip: 'تعديل',
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteCategory(category),
                  tooltip: 'حذف',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CategoryDialog extends StatefulWidget {
  final Category? category;

  const _CategoryDialog({this.category});

  @override
  _CategoryDialogState createState() => _CategoryDialogState();
}

class _CategoryDialogState extends State<_CategoryDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    if (widget.category != null) {
      _nameController.text = widget.category!.name;
      _isActive = widget.category!.isActive == 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.category != null;

    return AlertDialog(
      title: Text(isEditing ? 'تعديل القسم' : 'إضافة قسم جديد'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'اسم القسم',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال اسم القسم';
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            SwitchListTile(
              title: Text('نشط'),
              value: _isActive,
              onChanged: (value) => setState(() => _isActive = value),
              activeColor: kPrimaryColor,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('إلغاء'),
        ),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryColor,
            foregroundColor: Colors.white,
          ),
          child: Text(isEditing ? 'تحديث' : 'إضافة'),
        ),
      ],
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final category = Category(
        id: widget.category?.id,
        name: _nameController.text.trim(),
        isActive: _isActive ? 1 : 0,
      );
      Navigator.pop(context, category);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
