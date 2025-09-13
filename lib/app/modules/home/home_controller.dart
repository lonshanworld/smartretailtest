import 'package:get/get.dart';
import 'package:myapp/app/data/models/user.dart';
import 'package:myapp/app/data/services/auth_service.dart';

class HomeController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  // Expose the user object directly from the AuthService
  User? get user => _authService.user.value;

  // Reactive variables for dashboard stats
  final RxBool isLoading = true.obs;
  final RxMap<String, String> dashboardStats = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // Listen for changes in the authenticated user
    ever(_authService.user, _updateUser);
    // Fetch dashboard data when the controller is initialized
    fetchDashboardData();
  }

  void _updateUser(User? user) {
    // The UI will automatically update where the `user` getter is used
    update(); // Triggers a manual update if needed
  }

  void fetchDashboardData() {
    isLoading.value = true;
    // Simulate fetching data
    Future.delayed(const Duration(seconds: 1), () {
      dashboardStats.value = {
        'totalSales': '\$1,250',
        'newCustomers': '8',
        'openOrders': '3',
        'pendingIssues': '1',
      };
      isLoading.value = false;
    });
  }
}
