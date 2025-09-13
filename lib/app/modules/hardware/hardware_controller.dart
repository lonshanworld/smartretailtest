import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';

class HardwareController extends GetxController {
  final RxString barcode = ''.obs;
  final RxBool isScanning = false.obs;
  final RxBool isPrinterConnected = false.obs;
  final BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;
  final RxList<BluetoothDevice> devices = <BluetoothDevice>[].obs;
  final Rx<BluetoothDevice?> selectedDevice = Rx<BluetoothDevice?>(null);

  @override
  void onInit() {
    super.onInit();
    _getBluetoothDevices();
  }

  Future<void> scanBarcode() async {
    try {
      isScanning.value = true;
      barcode.value = await FlutterBarcodeScanner.scanBarcode(
        '#ff6666', // color
        'Cancel', // cancel button text
        true, // show flash icon
        ScanMode.BARCODE,
      );
    } finally {
      isScanning.value = false;
    }
  }

  Future<void> _getBluetoothDevices() async {
    try {
      devices.value = await bluetooth.getBondedDevices();
    } catch (e) {
      Get.snackbar('Error', 'Failed to get Bluetooth devices.');
    }
  }

  void selectDevice(BluetoothDevice? device) {
    selectedDevice.value = device;
  }

  Future<void> connectToPrinter() async {
    if (selectedDevice.value == null) {
      Get.snackbar('Error', 'Please select a printer.');
      return;
    }

    try {
      await bluetooth.connect(selectedDevice.value!);
      isPrinterConnected.value = true;
      Get.snackbar('Success', 'Printer connected.');
    } catch (e) {
      isPrinterConnected.value = false;
      Get.snackbar('Error', 'Failed to connect to printer.');
    }
  }

  Future<void> disconnectFromPrinter() async {
    try {
      await bluetooth.disconnect();
      isPrinterConnected.value = false;
      Get.snackbar('Success', 'Printer disconnected.');
    } catch (e) {
      Get.snackbar('Error', 'Failed to disconnect from printer.');
    }
  }

  Future<void> printReceipt() async {
    if (!(await bluetooth.isConnected ?? false)) {
      Get.snackbar('Error', 'Printer not connected.');
      return;
    }

    // Implement your receipt printing logic here
    // Example:
    bluetooth.printCustom("My Awesome Shop", 1, 1);
    bluetooth.printNewLine();
    bluetooth.printLeftRight("Item", "Price");
    bluetooth.printLeftRight("------------------", "-----");
    bluetooth.printLeftRight("Sample Item", "10.00");
    bluetooth.printNewLine();
    bluetooth.paperCut();
  }
}
