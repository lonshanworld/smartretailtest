import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/services/auth_service.dart';
import 'package:myapp/app/modules/dashboard/dashboard_controller.dart';
import 'package:myapp/app/modules/home/widgets/stat_card.dart';
import 'package:myapp/app/modules/main/main_controller.dart'; // Import MainController

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService authService = Get.find<AuthService>();
    // Find the MainController to control the bottom navigation
    final MainController mainController = Get.find<MainController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authService.logout(),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: () => controller.fetchDashboardData(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Welcome Message
                Text(
                  'Welcome Back!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Here is your sales overview for today.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),

                // Stats Grid
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    StatCard(
                      title: 'Total Sales',
                      value: '\$${controller.totalSales.value.toStringAsFixed(2)}',
                      icon: Icons.attach_money,
                      color: Colors.green,
                    ),
                    StatCard(
                      title: 'New Customers',
                      value: controller.newCustomers.value.toString(),
                      icon: Icons.person_add_alt_1,
                      color: Colors.blue,
                    ),
                    StatCard(
                      title: 'Pending Orders',
                      value: controller.pendingOrders.value.toString(),
                      icon: Icons.pending_actions,
                      color: Colors.orange,
                    ),
                    const StatCard(
                      title: 'Stock Alerts',
                      value: '3', // Placeholder
                      icon: Icons.warning_amber_rounded,
                      color: Colors.red,
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Quick Actions Section
                Text(
                  'Quick Actions',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 16.0,
                  runSpacing: 16.0,
                  children: [
                    _buildQuickActionButton(
                      context,
                      icon: Icons.add_shopping_cart,
                      label: 'New Sale',
                      onPressed: () {
                        // Navigate to the Inventory tab (index 1)
                        mainController.changePage(1);
                      },
                    ),
                    _buildQuickActionButton(
                      context,
                      icon: Icons.inventory_2_outlined,
                      label: 'Add Product',
                      onPressed: () {
                        // Navigate to the Inventory tab (index 1)
                        mainController.changePage(1);
                      },
                    ),
                    _buildQuickActionButton(
                      context,
                      icon: Icons.people_outline,
                      label: 'Manage Customers',
                      onPressed: () {
                        // For now, also navigates to Inventory tab
                        mainController.changePage(1);
                      },
                    ),
                    _buildQuickActionButton(
                      context,
                      icon: Icons.bar_chart_outlined,
                      label: 'View Reports',
                      onPressed: () {
                        // Navigate to the Reports tab (index 2)
                        mainController.changePage(2);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildQuickActionButton(BuildContext context, {required IconData icon, required String label, required VoidCallback onPressed}) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
