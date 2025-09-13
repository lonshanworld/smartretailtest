import 'package:get/get.dart';

class ApiService extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = 'https://api.example.com';
    httpClient.defaultContentType = 'application/json';

    // Add request and response modifiers as needed
  }

  Future<Response> getData(String path) async => await get(path);

  Future<Response> postData(String path, dynamic body) async => await post(path, body);

  Future<Response> putData(String path, dynamic body) async => await put(path, body);

  Future<Response> deleteData(String path) async => await delete(path);
}
