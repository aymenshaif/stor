import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'database_helper_merged.dart';

class DataExporter {
  static Future<void> exportAllDataToJson() async {
    final dbHelper = DatabaseHelper();

    // Get a platform-appropriate directory for app files
    final baseDir = await getApplicationDocumentsDirectory();
    final exportDir = Directory('${baseDir.path}/exported_data');
    if (!await exportDir.exists()) {
      await exportDir.create(recursive: true);
    }

    // Export products
    final products = await dbHelper.getProducts();
    final productsJson = jsonEncode(products.map((p) => p.toMap()).toList());
    await File('${exportDir.path}/products.json').writeAsString(productsJson);

    // Export users
    final users = await dbHelper.getUsers();
    final usersJson = jsonEncode(users.map((u) => u.toMap()).toList());
    await File('${exportDir.path}/users.json').writeAsString(usersJson);

    // Export ads
    final ads = await dbHelper.getAds();
    final adsJson = jsonEncode(ads.map((a) => a.toMap()).toList());
    await File('${exportDir.path}/ads.json').writeAsString(adsJson);

    // Export offers
    final offers = await dbHelper.getOffers();
    final offersJson = jsonEncode(offers.map((o) => o.toMap()).toList());
    await File('${exportDir.path}/offers.json').writeAsString(offersJson);

    // Export discounts
    final discounts = await dbHelper.getDiscounts();
    final discountsJson = jsonEncode(discounts.map((d) => d.toMap()).toList());
    await File('${exportDir.path}/discounts.json').writeAsString(discountsJson);

    // Export categories
    final categories = await dbHelper.getCategories();
    final categoriesJson = jsonEncode(categories.map((c) => c.toMap()).toList());
    await File('${exportDir.path}/categories.json').writeAsString(categoriesJson);

    print('Data exported to JSON files in ${exportDir.path}');
  }
}
