import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqlDb {
  static Database? _db;

  // نمط Singleton لضمان وجود نسخة واحدة فقط من الاتصال
  Future<Database?> get db async {
    if (_db == null) {
      _db = await initialDb();
      return _db;
    } else {
      return _db;
    }
  }

  // تهيئة وإنشاء ملف قاعدة البيانات
  initialDb() async {
    String databasePath = await getDatabasesPath();
    // اسم قاعدة البيانات
    String path = join(databasePath, 'aladrysi_store.db'); 
    
    Database mydb = await openDatabase(
      path, 
      onCreate: _onCreate, 
      version: 1, 
      onUpgrade: _onUpgrade
    );
    return mydb;
  }

  // هذه الدالة تعمل عند تحديث نسخة قاعدة البيانات مستقبلاً
  _onUpgrade(Database db, int oldVersion, int newVersion) {
    print("onUpgrade =====================================");
    // يمكن هنا إضافة كود لتعديل الجداول دون حذف البيانات
  }

  // إنشاء الجداول (تعمل مرة واحدة فقط عند تثبيت التطبيق)
  _onCreate(Database db, int version) async {
    
    // 1. جدول المستخدمين (Users)
    await db.execute('''
      CREATE TABLE "users" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "username" TEXT NOT NULL,
        "email" TEXT NOT NULL UNIQUE,
        "password" TEXT NOT NULL,
        "phone" TEXT NOT NULL,
        "role" TEXT NOT NULL DEFAULT 'user' 
      )
    ''');

    // 2. جدول الأقسام (Categories)
    await db.execute('''
      CREATE TABLE "categories" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "name_ar" TEXT NOT NULL,
        "name_en" TEXT NOT NULL,
        "image" TEXT NOT NULL
      )
    ''');

    // 3. جدول المنتجات (Products)
    await db.execute('''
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
        "discount_price" REAL DEFAULT 0,
        "is_featured" INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (cat_id) REFERENCES categories (id) ON DELETE CASCADE
      )
    ''');

    // 4. جدول الإعلانات (Ads)
    await db.execute('''
      CREATE TABLE "ads" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "title" TEXT,
        "description" TEXT,
        "image" TEXT NOT NULL
      )
    ''');

    // 5. جدول المفضلة (Favorites)
    await db.execute('''
      CREATE TABLE "favorites" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "user_id" INTEGER NOT NULL,
        "product_id" INTEGER NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
      )
    ''');

    // 6. جدول السلة (Cart)
    await db.execute('''
      CREATE TABLE "cart" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "user_id" INTEGER NOT NULL,
        "product_id" INTEGER NOT NULL,
        "quantity" INTEGER NOT NULL DEFAULT 1,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
      )
    ''');

    // 7. جدول الطلبات (Orders) - (محدث: يحتوي على details)
    await db.execute('''
      CREATE TABLE "orders" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, 
        "user_id" INTEGER NOT NULL,
        "total_price" REAL NOT NULL,
        "address" TEXT NOT NULL,
        "phone" TEXT NOT NULL,
        "details" TEXT NOT NULL, 
        "status" TEXT NOT NULL DEFAULT 'pending', 
        "date" TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // --- إدخال بيانات المشرف الافتراضي تلقائياً ---
    await db.execute('''
      INSERT INTO "users" (username, email, password, phone, role)
      VALUES ('Admin', 'aladrysy216@gmail.com', 'aymen123', '777000000', 'admin')
    ''');
    
    print("Database Created & Admin Account Inserted Successfully");
  }

  // --- دوال الاختصار للتعامل مع البيانات (CRUD) ---

  // قراءة البيانات (SELECT)
  readData(String sql) async {
    Database? mydb = await db;
    List<Map> response = await mydb!.rawQuery(sql);
    return response;
  }

  // إدخال بيانات (INSERT)
  insertData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawInsert(sql);
    return response;
  }

  // تحديث بيانات (UPDATE)
  updateData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }

  // حذف بيانات (DELETE)
  deleteData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql);
    return response;
  }
  
  // دالة لحذف قاعدة البيانات بالكامل (تستخدم فقط أثناء التطوير إذا أردت التصفير)
  myDeleteDatabase() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'aladrysi_store.db');
    await deleteDatabase(path);
    print("Database Deleted");
  }
}