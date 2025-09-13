import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/controllers/counter_controller.dart';
import 'package:myapp/app/routes/app_pages.dart';

class MyHomePage extends StatelessWidget {
  final CounterController ctrl = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GetX Counter'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Obx(() => Text(
                  '${ctrl.count}',
                  style: Theme.of(context).textTheme.headlineMedium,
                )),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed(Routes.SECOND_SCREEN), 
              child: Text('Go to Second Screen'),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ctrl.increment,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
