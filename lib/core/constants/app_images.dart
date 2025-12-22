// App images paths
class AppImages {
  // الجذر
  static const String rootImages = "assets/images";
  static const String staticImages = "$rootImages/img_static";
  static const String storeImages = "$rootImages/store";

  // --- صور ثابتة (Static) ---
  static const String logo = "$staticImages/logo.png";
  static const String logoApp = "$staticImages/logoapp.png"; // اللوجو الذي رفعته
  static const String deliveryTruck = "$staticImages/002-delivery-truck.png";
  static const String cashOnDelivery = "$staticImages/003-cash-on-delivery.png";
  static const String saleTag = "$staticImages/002-sale-tag.png";
  static const String avatar = "$staticImages/avatar.png";
  static const String noData = "$staticImages/nodata.gif";

  // --- صور المتجر (Store - Placeholder) ---
  // هذه صور مؤقتة للعرض، لاحقاً الصور ستأتي من قاعدة البيانات
  static const String mobile = "$storeImages/mobile.png";
  static const String laptop = "$staticImages/laptop.png"; 
  static const String headset = "$storeImages/headset.png";
}