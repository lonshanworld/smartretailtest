import 'package:get/get.dart';
import 'package:myapp/app/modules/home/home_screen.dart';
import 'package:myapp/app/modules/inventory/inventory_screen.dart';
import 'package:myapp/app/modules/reports/reports_screen.dart';
import 'package:myapp/app/modules/transactions/views/transactions_view.dart';

class MainController extends GetxController {
  final selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const InventoryScreen(),
    const ReportsScreen(),
    const TransactionsView(),
  ];

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }
}
