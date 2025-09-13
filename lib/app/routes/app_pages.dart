import 'package:get/get.dart';
import 'package:myapp/app/modules/checkout/bindings/checkout_binding.dart';
import 'package:myapp/app/modules/checkout/views/checkout_view.dart';
import 'package:myapp/app/modules/home/home_binding.dart';
import 'package:myapp/app/modules/home/home_screen.dart';
import 'package:myapp/app/modules/inventory/add_product_screen.dart';
import 'package:myapp/app/modules/inventory/bindings/add_product_binding.dart';
import 'package:myapp/app/modules/inventory/inventory_binding.dart';
import 'package:myapp/app/modules/inventory/inventory_screen.dart';
import 'package:myapp/app/modules/main/main_binding.dart';
import 'package:myapp/app/modules/main/main_screen.dart';
import 'package:myapp/app/modules/notifications/notification_binding.dart';
import 'package:myapp/app/modules/notifications/notification_screen.dart';
import 'package:myapp/app/modules/promotions/promotions_binding.dart';
import 'package:myapp/app/modules/promotions/promotions_page.dart';
import 'package:myapp/app/modules/reports/reports_binding.dart';
import 'package:myapp/app/modules/reports/reports_screen.dart';
import 'package:myapp/app/modules/staff/staff_binding.dart';
import 'package:myapp/app/modules/staff/staff_screen.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/app/modules/transactions/bindings/transactions_binding.dart';
import 'package:myapp/app/modules/transactions/views/transactions_view.dart';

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
    GetPage(
      name: Routes.PROMOTIONS,
      page: () => const PromotionsPage(),
      binding: PromotionsBinding(),
    ),
    GetPage(
      name: Routes.CHECKOUT,
      page: () => const CheckoutView(),
      binding: CheckoutBinding(),
    ),
    GetPage(
      name: Routes.STAFF,
      page: () => const StaffScreen(),
      binding: StaffBinding(),
    ),
    GetPage(
      name: Routes.TRANSACTIONS,
      page: () => const TransactionsView(),
      binding: TransactionsBinding(),
    ),
    GetPage(
      name: Routes.NOTIFICATIONS,
      page: () => const NotificationScreen(),
      binding: NotificationBinding(),
    ),
  ];
}
