import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/hardware/hardware_controller.dart';

class HardwareScreen extends GetView<HardwareController> {
  const HardwareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hardware Integration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Barcode Scanner',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Obx(() => Text('Scanned Barcode: ${controller.barcode.value}')),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.scanBarcode,
              child: Obx(() => controller.isScanning.value
                  ? const CircularProgressIndicator()
                  : const Text('Scan Barcode')),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            const Text(
              'Bluetooth Printer',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Obx(() => DropdownButton<BluetoothDevice>(
                  hint: const Text('Select Printer'),
                  value: controller.selectedDevice.value,
                  items: controller.devices.map((device) {
                    return DropdownMenuItem(
                      value: device,
                      child: Text(device.name ?? 'Unknown Device'),
                    );
                  }).toList(),
                  onChanged: (device) => controller.selectDevice(device),
                )),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: controller.connectToPrinter,
                  child: const Text('Connect'),
                ),
                ElevatedButton(
                  onPressed: controller.disconnectFromPrinter,
                  child: const Text('Disconnect'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Obx(() => Text(
                'Printer Status: ${controller.isPrinterConnected.value ? "Connected" : "Disconnected"}')),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.printReceipt,
              child: const Text('Print Receipt'),
            ),
          ],
        ),
      ),
    );
  }
}
