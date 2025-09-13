import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/user.dart';
import 'package:myapp/app/data/services/api_service.dart';

class AuthService extends GetxService {
  final ApiService _apiService = Get.find<ApiService>();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  static const _tokenKey = 'auth_token';
  static const _userKey = 'user_profile';

  final RxBool isAuthenticated = false.obs;
  final RxnString _token = RxnString();
  final Rxn<User> user = Rxn<User>();

  String? get token => _token.value;

  Future<AuthService> init() async {
    await _tryAutoLogin();
    return this;
  }

  Future<void> _tryAutoLogin() async {
    final savedToken = await _secureStorage.read(key: _tokenKey);
    if (savedToken != null) {
      _token.value = savedToken;
      isAuthenticated.value = true;
      _apiService.httpClient.addRequestModifier<void>((request) {
        request.headers['Authorization'] = 'Bearer $savedToken';
        return request;
      });
      await fetchUserProfile();
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      final response = await _apiService.postData('/auth/login', {
        'email': email,
        'password': password,
      });

      if (response.isOk && response.body['token'] != null) {
        final newToken = response.body['token'] as String;
        await _saveToken(newToken);
        await fetchUserProfile();
        return true;
      } else {
        Get.snackbar(
            'Login Failed', response.body['message'] ?? 'Invalid credentials');
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred during login.');
      return false;
    }
  }

  Future<void> fetchUserProfile() async {
    try {
      final response = await _apiService.getData('/auth/profile');
      if (response.isOk) {
        user.value = User.fromJson(response.body);
        await _secureStorage.write(
            key: _userKey, value: user.value!.toJson().toString());
      }
    } catch (e) {
      Get.snackbar('Error', 'Could not fetch user profile.');
    }
  }

  Future<void> logout() async {
    await _secureStorage.delete(key: _tokenKey);
    await _secureStorage.delete(key: _userKey);
    _token.value = null;
    user.value = null;
    isAuthenticated.value = false;
    Get.offAllNamed('/login');
  }

  Future<void> _saveToken(String newToken) async {
    await _secureStorage.write(key: _tokenKey, value: newToken);
    _token.value = newToken;
    isAuthenticated.value = true;
    _apiService.httpClient.addRequestModifier<void>((request) {
      request.headers['Authorization'] = 'Bearer $newToken';
      return request;
    });
  }
}
