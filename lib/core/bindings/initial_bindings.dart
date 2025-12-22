import 'package:get/get.dart';
// import '../../core/class/crud.dart'; // إذا كنا نستخدم كلاس للطلبات الخارجية، حالياً نعتمد على SqlDb مباشرة
// يمكننا هنا حقن أي شيء عام

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    // هنا نضع أي كونترولر نحتاجه طوال فترة حياة التطبيق
    // حالياً لا نحتاج شيئاً محدداً لأننا نحقن AuthController عند الحاجة
  }
}