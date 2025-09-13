import 'package:get/get.dart';
import 'package:myapp/app/data/services/stats_service.dart';

class DashboardController extends GetxController {
  final StatsService _statsService = Get.find<StatsService>();

  // Observables for the dashboard stats
  final totalSales = 0.0.obs;
  final newCustomers = 0.obs;
  final pendingOrders = 0.obs;

  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDashboardData();
  }

  Future<void> fetchDashboardData() async {
    try {
      isLoading(true);
      // Fetch all stats in parallel
      final salesFuture = _statsService.getTotalSales();
      final customersFuture = _statsService.getNewCustomers();
      final ordersFuture = _statsService.getPendingOrders();

      // Await all futures
      final results = await Future.wait([salesFuture, customersFuture, ordersFuture]);

      // Assign results to observables
      totalSales.value = results[0] as double;
      newCustomers.value = results[1] as int;
      pendingOrders.value = results[2] as int;
    } catch (e) {
      // Handle error, e.g., show a snackbar
      Get.snackbar('Error', 'Failed to load dashboard data.');
    } finally {
      isLoading(false);
    }
  }
}
