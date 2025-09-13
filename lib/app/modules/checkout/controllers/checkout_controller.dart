import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:get/get.dart';

class CheckoutController extends GetxController {
  // Holds the list of items in the cart
  final cartItems = <Map<String, dynamic>>[].obs;

  // Holds the applied promotion code
  final promotionCode = ''.obs;

  // Holds the selected payment method
  final paymentMethod = 'Cash'.obs;

  // Holds the search results
  final searchResults = <Map<String, dynamic>>[].obs;

  // A simulated list of all available products
  final _allProducts = [
    {'name': 'Laptop', 'price': 1200.00},
    {'name': 'Mouse', 'price': 25.00},
    {'name': 'Keyboard', 'price': 75.00},
    {'name': 'Monitor', 'price': 300.00},
    {'name': 'Webcam', 'price': 50.00},
    {'name': 'Microphone', 'price': 80.00},
    {'name': 'Headphones', 'price': 150.00},
  ];

  // Calculates the subtotal of all items in the cart
  double get subtotal =>
      cartItems.fold(0, (sum, item) => sum + (item['price'] as double));

  // Calculates the discount based on the promotion code
  double get discount {
    if (promotionCode.value == 'SAVE10') {
      return subtotal * 0.1;
    }
    return 0;
  }

  // Calculates the total amount after applying the discount
  double get total => subtotal - discount;

  @override
  void onInit() {
    super.onInit();
    // Fetch initial data or perform setup
    _loadCartItems();
  }

  // Example method to load cart items (replace with actual data fetching)
  void _loadCartItems() {
    cartItems.addAll([
      {'name': 'Product 1', 'price': 10.00},
      {'name': 'Product 2', 'price': 15.50},
      {'name': 'Product 3', 'price': 5.75},
    ]);
  }

  // Adds an item to the cart
  void addItem(Map<String, dynamic> item) {
    cartItems.add(item);
  }

  // Removes an item from the cart
  void removeItem(Map<String, dynamic> item) {
    cartItems.remove(item);
  }

  // Applies a promotion code
  void applyPromotion(String code) {
    promotionCode.value = code;
  }

  // Sets the payment method
  void setPaymentMethod(String method) {
    paymentMethod.value = method;
  }

  // Processes the final sale
  void completeSale() {
    // Implement the logic to finalize the sale, e.g.,
    // - Save the transaction to a database
    // - Print a receipt
    // - Update inventory
    Get.snackbar(
      'Success',
      'Sale completed successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Scans a barcode and adds the product to the cart
  Future<void> scanBarcode() async {
    try {
      final String barcode = await FlutterBarcodeScanner.scanBarcode(
        '#ff6666', // Color for the scan button
        'Cancel', // Text for the cancel button
        true, // Show flash icon
        ScanMode.BARCODE, // Scan mode
      );

      if (barcode != '-1') {
        final product = await getProductFromBarcode(barcode);
        if (product != null) {
          addItem(product);
        }
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to scan barcode: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Simulates fetching a product from a database based on a barcode
  Future<Map<String, dynamic>?> getProductFromBarcode(String barcode) async {
    // In a real application, you would query your database
    // or an API to get the product details.
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    // Example product data
    final products = {
      '123456789': {'name': 'Scanned Product', 'price': 25.00},
      '987654321': {'name': 'Another Scanned Product', 'price': 30.00},
    };

    return products[barcode];
  }

  // Searches for products based on a query
  void searchProducts(String query) {
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }

    searchResults.value = _allProducts
        .where((product) => (product['name'] as String)
            .toLowerCase()
            .contains(query.toLowerCase()))
        .toList();
  }

  // Clears the search results
  void clearSearch() {
    searchResults.clear();
  }
}
