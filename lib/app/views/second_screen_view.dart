import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/controllers/counter_controller.dart';

class SecondScreen extends StatelessWidget {
  final CounterController ctrl = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Second Screen'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter value from previous screen:'),
            Obx(() => Text(
                  '${ctrl.count}',
                  style: Theme.of(context).textTheme.headlineMedium,
                )),
          ],
        ),
      ),
    );
  }
}
