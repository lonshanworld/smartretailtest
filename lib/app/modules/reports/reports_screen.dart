import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/reports/reports_controller.dart';

class ReportsScreen extends GetView<ReportsController> {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
      ),
      body: const Center(
        child: Text('Reports Screen'),
      ),
    );
  }
}
