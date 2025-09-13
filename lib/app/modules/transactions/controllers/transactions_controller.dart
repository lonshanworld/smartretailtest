import 'package:get/get.dart';

import '../../../models/transaction_model.dart';

class TransactionsController extends GetxController {
  final transactions = <TransactionModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadTransactions();
  }

  void loadTransactions() {
    // In a real app, you would fetch this data from a database or API
    transactions.assignAll([
      TransactionModel(
        id: '1',
        items: [
          {'name': 'Laptop', 'price': 1200.00},
          {'name': 'Mouse', 'price': 25.00},
        ],
        subtotal: 1225.00,
        discount: 122.50,
        total: 1102.50,
        paymentMethod: 'Card',
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
      TransactionModel(
        id: '2',
        items: [
          {'name': 'Keyboard', 'price': 75.00},
          {'name': 'Monitor', 'price': 300.00},
        ],
        subtotal: 375.00,
        discount: 0,
        total: 375.00,
        paymentMethod: 'Cash',
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ]);
  }
}
