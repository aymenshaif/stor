enum StatusRequest {
  none,    // لا يوجد عملية حالياً
  loading, // جاري التحميل (انتظار قاعدة البيانات)
  success, // تمت العملية بنجاح
  failure, // فشل (لا يوجد بيانات أو خطأ)
  serverFailure, // خطأ في النظام
}