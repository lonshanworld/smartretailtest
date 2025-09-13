import 'package:get/get.dart';
import 'package:myapp/app/data/models/product.dart';
import 'package:myapp/app/data/services/api_service.dart';

class InventoryController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  final RxBool isLoading = true.obs;
  final RxList<Product> products = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      final response = await _apiService.getData('/products');
      if (response.isOk) {
        final productList = (response.body['products'] as List)
            .map((json) => Product.fromJson(json as Map<String, dynamic>))
            .toList();
        products.assignAll(productList);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addProduct(Product product) async {
    products.add(product);
  }

  Future<void> updateProduct(Product product) async {
    // Implementation for updating a product
  }

  Future<void> stockIn(Product product, int quantity) async {
    // Implementation for stocking in
  }
}
