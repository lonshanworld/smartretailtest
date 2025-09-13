import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/home/home_controller.dart';
import 'package:myapp/app/modules/home/widgets/stat_card.dart';

class Dashboard extends GetView<HomeController> {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => Text(
                  'Welcome, ${controller.user?.name ?? 'User'}!',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                )),
            const SizedBox(height: 20),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              return GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  StatCard(
                    title: 'Total Sales',
                    value: controller.dashboardStats['totalSales'] ?? 'N/A',
                    icon: Icons.attach_money,
                    color: Colors.green,
                  ),
                  StatCard(
                    title: 'New Customers',
                    value: controller.dashboardStats['newCustomers'] ?? 'N/A',
                    icon: Icons.person_add,
                    color: Colors.blue,
                  ),
                  StatCard(
                    title: 'Open Orders',
                    value: controller.dashboardStats['openOrders'] ?? 'N/A',
                    icon: Icons.shopping_cart,
                    color: Colors.orange,
                  ),
                  StatCard(
                    title: 'Pending Issues',
                    value: controller.dashboardStats['pendingIssues'] ?? 'N/A',
                    icon: Icons.warning,
                    color: Colors.red,
                  ),
                ],
              );
            }),
            const SizedBox(height: 20),
            const Text(
              'Recent Activity',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    leading: Icon(Icons.shopping_cart_checkout),
                    title: Text('New order #1234 placed'),
                    subtitle: Text('10 minutes ago'),
                  ),
                  ListTile(
                    leading: Icon(Icons.person_add_alt_1),
                    title: Text('New customer registered'),
                    subtitle: Text('30 minutes ago'),
                  ),
                  ListTile(
                    leading: Icon(Icons.payment),
                    title: Text('Payment received from order #1233'),
                    subtitle: Text('1 hour ago'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
