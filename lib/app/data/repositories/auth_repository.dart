import 'package:get/get.dart';

class AuthRepository extends GetConnect {
  Future<Response> login(String email, String password) async {
    // In a real app, you would make a POST request to your API
    // For now, we'll simulate a successful login
    await Future.delayed(const Duration(seconds: 1));
    return const Response(
      body: {'token': 'fake-jwt-token'},
      statusCode: 200,
    );
  }
}
