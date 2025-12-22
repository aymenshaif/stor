import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqlDb {
  static Database? _db;

  Future<Database?> get db async {
    if (_db == null) {
      _db = await initialDb();
      return _db;
    } else {
      return _db;
    }
  }

  initialDb() async {
    String databasepath = await getDatabasesPath();
    String path = join(databasepath, 'elidrissi_store_v2.db'); // غيرنا الاسم لضمان تحديث القاعدة
    Database mydb = await openDatabase(path, onCreate: _onCreate, version: 1, onUpgrade: _onUpgrade);
    return mydb;
  }

  _onUpgrade(Database db, int oldVersion, int newVersion) {
    print("onUpgrade =====================================");
  }

  _onCreate(Database db, int version) async {
    Batch batch = db.batch();

    // 1. جدول المستخدمين
    batch.execute('''
      CREATE TABLE "users" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "username" TEXT NOT NULL,
        "email" TEXT NOT NULL,
        "password" TEXT NOT NULL,
        "phone" TEXT NOT NULL,
        "role" TEXT NOT NULL
      )
    ''');

    // 2. جدول الأقسام
    batch.execute('''
      CREATE TABLE "categories" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "name_ar" TEXT NOT NULL,
        "name_en" TEXT NOT NULL,
        "image" TEXT NOT NULL
      )
    ''');

    // 3. جدول المنتجات
    batch.execute('''
      CREATE TABLE "products" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "cat_id" INTEGER NOT NULL,
        "name_ar" TEXT NOT NULL,
        "name_en" TEXT NOT NULL,
        "description_ar" TEXT NOT NULL,
        "description_en" TEXT NOT NULL,
        "image" TEXT NOT NULL,
        "price" REAL NOT NULL,
        "is_discount" INTEGER NOT NULL DEFAULT 0,
        "discount_price" REAL NOT NULL DEFAULT 0,
        "is_featured" INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (cat_id) REFERENCES categories (id) ON DELETE CASCADE
      )
    ''');

    // 4. جدول الإعلانات
    batch.execute('''
      CREATE TABLE "ads" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "title" TEXT NOT NULL,
        "description" TEXT NOT NULL,
        "image" TEXT NOT NULL
      )
    ''');

    // 5. جدول السلة
    batch.execute('''
      CREATE TABLE "cart" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "user_id" INTEGER NOT NULL,
        "product_id" INTEGER NOT NULL,
        "quantity" INTEGER NOT NULL
      )
    ''');

    // 6. جدول المفضلة
    batch.execute('''
      CREATE TABLE "favorites" (
        "user_id" INTEGER NOT NULL,
        "product_id" INTEGER NOT NULL,
        PRIMARY KEY (user_id, product_id)
      )
    ''');

    // 7. جدول الطلبات (تم التعديل: إضافة customer_name وتعديل status)
    // Status Codes: 
    // 0 = طلب جديد (New/Pending)
    // 1 = قيد التحضير/مقبول (Accepted/Preparing)
    // 2 = تم التسليم/أرشيف (Delivered/Archived)
    batch.execute('''
      CREATE TABLE "orders" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "user_id" INTEGER NOT NULL,
        "customer_name" TEXT NOT NULL, 
        "total_price" REAL NOT NULL,
        "address" TEXT NOT NULL,
        "phone" TEXT NOT NULL,
        "details" TEXT NOT NULL,
        "status" INTEGER NOT NULL DEFAULT 0,
        "date" TEXT NOT NULL
      )
    ''');

    await batch.commit();
    print(" onCreate =====================================");
  }

  readData(String sql) async {
    Database? mydb = await db;
    List<Map> response = await mydb!.rawQuery(sql);
    return response;
  }

  insertData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawInsert(sql);
    return response;
  }

  updateData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }

  deleteData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql);
    return response;
  }
}