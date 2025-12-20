// lib/database/database_helper.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/product.dart';
import '../models/ad.dart';
import '../models/offer.dart';
import '../models/discount.dart';
import '../models/user.dart';
import '../models/category.dart';

class DatabaseHelper {
  // Singleton pattern
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'products.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT, -- ID تلقائي
        price REAL NOT NULL,
        title TEXT NOT NULL,
        subTitle TEXT NOT NULL,
        description TEXT NOT NULL,
        image TEXT NOT NULL,
        category TEXT NOT NULL DEFAULT 'الإلكترونيات',
        category_id INTEGER
      )
    ''');
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        role TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE ads(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        imagePath TEXT,
        duration INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE offers(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        discountPercent REAL NOT NULL,
        productId INTEGER,
        duration INTEGER NOT NULL,
        image TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE discounts(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        discountPercent REAL NOT NULL,
        code TEXT NOT NULL,
        image TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE categories(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        image TEXT,
        isActive INTEGER DEFAULT 1
      )
    ''');

    // Insert default categories
    await db.insert('categories', {'name': 'قسم المنتجات المميزة', 'isActive': 1});
    await db.insert('categories', {'name': 'الإلكترونيات', 'isActive': 1});
    await db.insert('categories', {'name': 'الأغذية', 'isActive': 1});
    await db.insert('categories', {'name': 'الخضروات', 'isActive': 1});
    await db.insert('categories', {'name': 'الفواكه', 'isActive': 1});
    await db.insert('categories', {'name': 'الملابس', 'isActive': 1});

    // Insert default admin user
    await db.insert('users', {
      'name': 'aymen',
      'email': 'aladrysy216@gmail.com',
      'password': 'aymen123',
      'role': 'admin'
    });
  }

  // إضافة منتج جديد (سيتم تعيين ID تلقائياً)
  Future<int> insertProduct(Product product) async {
    Database db = await database;

    // لا نمرر ID وسيتم تعيينه تلقائياً
    return await db.insert('products', product.toMap());
  }

  // جلب جميع المنتجات
  Future<List<Product>> getProducts() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('products');
    return List.generate(maps.length, (i) {
      return Product.fromMap(maps[i]);
    });
  }

  // جلب منتج محدد بواسطة ID
  Future<Product?> getProduct(int id) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Product.fromMap(maps.first);
    }
    return null;
  }

  // تحديث منتج
  Future<int> updateProduct(Product product) async {
    Database db = await database;
    return await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  // حذف منتج
  Future<int> deleteProduct(int id) async {
    Database db = await database;
    return await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // البحث عن منتجات
  Future<List<Product>> searchProducts(String query) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'products',
      where: 'title LIKE ? OR subTitle LIKE ? OR description LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
    );
    return List.generate(maps.length, (i) {
      return Product.fromMap(maps[i]);
    });
  }

  // التحقق من وجود بيانات
  Future<bool> hasData() async {
    Database db = await database;
    int count = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM products')) ?? 0;
    return count > 0;
  }

  // إضافة بيانات أولية إذا كانت الجدول فارغ
  Future<void> addSampleProducts() async {
    if (!await hasData()) {
      // Get the category ids
      final categories = await getCategories();
      int? electronicsCategoryId;
      int? featuredCategoryId;
      for (var cat in categories) {
        if (cat.name == "الإلكترونيات") {
          electronicsCategoryId = cat.id;
        } else if (cat.name == "قسم المنتجات المميزة") {
          featuredCategoryId = cat.id;
        }
      }
      electronicsCategoryId ??= 2; // fallback
      featuredCategoryId ??= 1; // fallback

      List<Product> sampleProducts = [
        Product(
          id: 1,
          price: 59,
          title: "سماعات لاسلكية",
          subTitle: "جودة صوت عالية",
          image: "assets/images/store/airpod.png",
          description:
          "لوريم ايبسوم دولار سيت أميت ,كونسيكتيتور أدايبا يسكينج أليايت,سيت دو أيوسمود تيمبور أنكايديديونتيوت لابوري ات دولار ماجنا أليكيوا.",
          categoryId: featuredCategoryId, // Assign to featured category
        ),
        Product(
          id: 2,
          price: 1099,
          title: "جهاز موبايل",
          subTitle: "وأصبح للموبايل قوة",
          image: "assets/images/store/mobile.png",
          description:
          "لوريم ايبسوم دولار سيت أميت ,كونسيكتيتور أدايبا يسكينج أليايت,سيت دو أيوسمود تيمبور أنكايديديونتيوت لابوري ات دولار ماجنا أليكيوا.",
          categoryId: featuredCategoryId, // Assign to featured category
        ),
        Product(
          id: 3,
          price: 39,
          title: "نظارات ثلاثية الأبعاد",
          subTitle: "لنقلك للعالم الافتراضي",
          image: "assets/images/store/class.png",
          description:
          "لوريم ايبسوم دولار سيت أميت ,كونسيكتيتور أدايبا يسكينج أليايت,سيت دو أيوسمود تيمبور أنكايديديونتيوت لابوري ات دولار ماجنا أليكيوا.",
          categoryId: electronicsCategoryId,
        ),
        Product(
          id: 4,
          price: 56,
          title: "سماعات",
          subTitle: "لساعات استماع طويلة",
          image: "assets/images/store/headset.png",
          description:
          "لوريم ايبسوم دولار سيت أميت ,كونسيكتيتور أدايبا يسكينج أليايت,سيت دو أيوسمود تيمبور أنكايديديونتيوت لابوري ات دولار ماجنا أليكيوا.",
          categoryId: electronicsCategoryId,
        ),
        Product(
          id: 5,
          price: 68,
          title: "مسجل صوت",
          subTitle: "سجل اللحظات المهمة حولك",
          image: "assets/images/store/speaker.png",
          description:
          "لوريم ايبسوم دولار سيت أميت ,كونسيكتيتور أدايبا يسكينج أليايت,سيت دو أيوسمود تيمبور أنكايديديونتيوت لابوري ات دولار ماجنا أليكيوا.",
          categoryId: electronicsCategoryId,
        ),
        Product(
          id: 6,
          price: 39,
          title: "كاميرات كمبيوتر",
          subTitle: "بجودة ودقة صورة عالية",
          image: "assets/images/store/camera.png",
          description:
          "لوريم ايبسوم دولار سيت أميت ,كونسيكتيتور أدايبا يسكينج أليايت,سيت دو أيوسمود تيمبور أنكايديديونتيوت لابوري ات دولار ماجنا أليكيوا.",
          categoryId: electronicsCategoryId,
        ),
      ];

      for (var product in sampleProducts) {
        await insertProduct(product);
      }
    }
  }

  // Ads methods
  Future<int> insertAd(Ad ad) async {
    Database db = await database;
    return await db.insert('ads', ad.toMap());
  }

  Future<List<Ad>> getAds() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('ads');
    return List.generate(maps.length, (i) {
      return Ad.fromMap(maps[i]);
    });
  }

  Future<int> deleteAd(int id) async {
    Database db = await database;
    return await db.delete('ads', where: 'id = ?', whereArgs: [id]);
  }

  // Offers methods
  Future<int> insertOffer(Offer offer) async {
    Database db = await database;
    return await db.insert('offers', offer.toMap());
  }

  Future<List<Offer>> getOffers() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('offers');
    return List.generate(maps.length, (i) {
      return Offer.fromMap(maps[i]);
    });
  }

  Future<int> deleteOffer(int id) async {
    Database db = await database;
    return await db.delete('offers', where: 'id = ?', whereArgs: [id]);
  }

  // Discounts methods
  Future<int> insertDiscount(Discount discount) async {
    Database db = await database;
    return await db.insert('discounts', discount.toMap());
  }

  Future<List<Discount>> getDiscounts() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('discounts');
    return List.generate(maps.length, (i) {
      return Discount.fromMap(maps[i]);
    });
  }

  Future<int> deleteDiscount(int id) async {
    Database db = await database;
    return await db.delete('discounts', where: 'id = ?', whereArgs: [id]);
  }

  // User methods
  Future<int> insertUser(User user) async {
    Database db = await database;
    return await db.insert('users', user.toMap());
  }

  Future<User?> getUser(String email) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    }
    return null;
  }

  Future<List<User>> getUsers() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('users');
    return List.generate(maps.length, (i) {
      return User.fromMap(maps[i]);
    });
  }

  Future<void> addDefaultAdmin() async {
    final adminUser = User(
      name: 'aymen',
      email: 'aladrysy216@gmail.com',
      password: 'aymen123',
      role: 'admin',
    );
    final existingAdmin = await getUser('aladrysy216@gmail.com');
    if (existingAdmin == null) {
      await insertUser(adminUser);
    }
  }

  // Categories methods
  Future<int> insertCategory(Category category) async {
    Database db = await database;
    return await db.insert('categories', category.toMap());
  }

  Future<List<Category>> getCategories() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('categories');
    return List.generate(maps.length, (i) {
      return Category.fromMap(maps[i]);
    });
  }

  Future<Category?> getCategory(int id) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Category.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateCategory(Category category) async {
    Database db = await database;
    return await db.update(
      'categories',
      category.toMap(),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  Future<int> deleteCategory(int id) async {
    Database db = await database;
    return await db.delete('categories', where: 'id = ?', whereArgs: [id]);
  }

  Future<Category?> getCategoryByName(String name) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'categories',
      where: 'name = ?',
      whereArgs: [name],
    );
    if (maps.isNotEmpty) {
      return Category.fromMap(maps.first);
    }
    return null;
  }
}
