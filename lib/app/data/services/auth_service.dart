import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/user.dart';
import 'package:myapp/app/data/services/database_service.dart';
import 'package:sqflite/sqflite.dart';

class AuthService extends GetxService {
  final DatabaseService _dbService = Get.find<DatabaseService>();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  static const _loggedInKey = 'is_logged_in';

  final RxBool isAuthenticated = false.obs;
  final Rxn<User> user = Rxn<User>();

  Future<AuthService> init() async {
    await _tryAutoLogin();
    return this;
  }

  Future<void> _tryAutoLogin() async {
    final isLoggedIn = await _secureStorage.read(key: _loggedInKey);
    if (isLoggedIn == 'true') {
      // In a real app, you might want to load user data here
      isAuthenticated.value = true;
    }
  }

  Future<bool> login(String username, String password) async {
    try {
      final db = await _dbService.database;
      final List<Map<String, dynamic>> maps = await db.query(
        'users',
        where: 'username = ? AND password = ?',
        whereArgs: [username, password],
      );

      if (maps.isNotEmpty) {
        user.value = User.fromJson(maps.first);
        await _secureStorage.write(key: _loggedInKey, value: 'true');
        isAuthenticated.value = true;
        return true;
      } else {
        Get.snackbar('Login Failed', 'Invalid username or password');
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred during login.');
      return false;
    }
  }

  Future<void> logout() async {
    await _secureStorage.delete(key: _loggedInKey);
    user.value = null;
    isAuthenticated.value = false;
    Get.offAllNamed('/login');
  }
}
