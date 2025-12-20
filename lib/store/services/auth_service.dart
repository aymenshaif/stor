import 'package:aymen/store/database/database_helper_merged.dart';

import '../models/user.dart';
import '../database/database_helper_merged.dart';

class AuthService {
  static User? _currentUser;

  static User? get currentUser => _currentUser;

  static bool get isLoggedIn => _currentUser != null;

  static bool get isAdmin => _currentUser?.role == 'admin';

  static Future<bool> login(String email, String password) async {
    final dbHelper = DatabaseHelper();
    final user = await dbHelper.getUser(email);
    if (user != null && user.password == password) {
      _currentUser = user;
      return true;
    }
    return false;
  }

  static Future<bool> register(String name, String email, String password) async {
    final dbHelper = DatabaseHelper();
    final existingUser = await dbHelper.getUser(email);
    if (existingUser != null) {
      return false; // Email already exists
    }
    final newUser = User(
      name: name,
      email: email,
      password: password,
      role: 'user',
    );
    await dbHelper.insertUser(newUser);
    _currentUser = newUser;
    return true;
  }

  static void logout() {
    _currentUser = null;
  }
}
