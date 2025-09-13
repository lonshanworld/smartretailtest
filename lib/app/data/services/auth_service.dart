import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/services/api_service.dart';

class AuthService extends GetxService {
  final ApiService _apiService = Get.find<ApiService>();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  static const _tokenKey = 'auth_token';

  // Observable property to track authentication status
  final RxBool isAuthenticated = false.obs;

  // Token property - reactive so UI can update when it changes
  final RxnString _token = RxnString();

  String? get token => _token.value;

  @override
  void onInit() {
    super.onInit();
    // Check for a saved token on startup to maintain the session
    _tryAutoLogin();
  }

  Future<void> _tryAutoLogin() async {
    final savedToken = await _secureStorage.read(key: _tokenKey);
    if (savedToken != null) {
      _token.value = savedToken;
      isAuthenticated.value = true;
      // Optionally, you can also update the ApiService headers here
      _apiService.httpClient.addRequestModifier<void>((request) {
        request.headers['Authorization'] = 'Bearer $savedToken';
        return request;
      });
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
        return true;
      } else {
        Get.snackbar('Login Failed', response.body['message'] ?? 'Invalid credentials');
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred during login.');
      return false;
    }
  }

  Future<void> logout() async {
    await _secureStorage.delete(key: _tokenKey);
    _token.value = null;
    isAuthenticated.value = false;
    // You might want to clear other user-related data as well
    Get.offAllNamed('/login'); // Redirect to login screen
  }

  Future<void> _saveToken(String newToken) async {
    await _secureStorage.write(key: _tokenKey, value: newToken);
    _token.value = newToken;
    isAuthenticated.value = true;
    // Update the ApiService to use the new token for subsequent requests
    _apiService.httpClient.addRequestModifier<void>((request) {
      request.headers['Authorization'] = 'Bearer $newToken';
      return request;
    });
  }
}
