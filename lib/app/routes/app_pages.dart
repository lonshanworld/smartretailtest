import 'package:get/get.dart';
import 'package:myapp/app/modules/home/home_binding.dart';
import 'package:myapp/app/modules/home/home_screen.dart';
import 'package:myapp/app/modules/inventory/add_product_screen.dart';
import 'package:myapp/app/modules/inventory/bindings/add_product_binding.dart';
import 'package:myapp/app/modules/inventory/inventory_binding.dart';
import 'package:myapp/app/modules/inventory/inventory_screen.dart';
import 'package:myapp/app/modules/main/main_binding.dart';
import 'package:myapp/app/modules/main/main_screen.dart';
import 'package:myapp/app/modules/reports/reports_binding.dart';
import 'package:myapp/app/modules/reports/reports_screen.dart';
import 'package:myapp/app/routes/app_routes.dart';

class AppPages {
  static const INITIAL = Routes.MAIN;

  static final routes = [
    GetPage(
      name: Routes.MAIN,
      page: () => const MainScreen(),
      binding: MainBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.INVENTORY,
      page: () => const InventoryScreen(),
      binding: InventoryBinding(),
    ),
    GetPage(
      name: Routes.ADD_PRODUCT,
      page: () => const AddProductScreen(),
      binding: AddProductBinding(),
    ),
    GetPage(
      name: Routes.REPORTS,
      page: () => const ReportsScreen(),
      binding: ReportsBinding(),
    ),
  ];
}
