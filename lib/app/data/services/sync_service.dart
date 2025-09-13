import 'dart:async';
import 'dart:developer' as developer;

import 'package:get/get.dart';
import 'package:myapp/app/data/services/database_service.dart';
import 'package:sqflite/sqflite.dart';

class SyncService extends GetxService {
  final DatabaseService _dbService = Get.find<DatabaseService>();
  Timer? _syncTimer;

  Future<SyncService> init() async {
    // Start a timer to sync every 1 minute for demonstration
    _syncTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _syncData();
    });
    // Run an initial sync on startup
    _syncData();
    return this;
  }

  @override
  void onClose() {
    _syncTimer?.cancel();
    super.onClose();
  }

  Future<void> _syncData() async {
    developer.log('Starting data synchronization...', name: 'SyncService');
    await _pushLocalChanges();
    await _pullCloudUpdates();
    developer.log('Data synchronization finished.', name: 'SyncService');
  }

  Future<void> _pushLocalChanges() async {
    developer.log('Pushing local changes to the cloud...', name: 'SyncService');
    final db = await _dbService.database;
    const tables = ['users', 'products', 'sales', 'staff', 'promotions'];

    for (var table in tables) {
      final recordsToPush = await db.query(
        table,
        where: 'sync_status = ? OR sync_status = ?',
        whereArgs: ['new', 'updated'],
      );

      if (recordsToPush.isNotEmpty) {
        developer.log('Found ${recordsToPush.length} records in `$table` to push.', name: 'SyncService');
        // *** SIMULATION: Pushing data to a cloud API ***
        // In a real app, you would make a network request here, for example:
        // await _apiService.post('/sync/$table', recordsToPush);
        developer.log('Simulating API call to push `$table` data.', name: 'SyncService');

        // After successful push, update the sync_status to 'synced'
        for (var record in recordsToPush) {
          await db.update(
            table,
            {'sync_status': 'synced', 'last_modified': DateTime.now().toIso8601String()},
            where: 'id = ?',
            whereArgs: [record['id']],
          );
        }
        developer.log('Updated sync status for pushed records in `$table`.', name: 'SyncService');
      }
    }
    developer.log('Finished pushing local changes.', name: 'SyncService');
  }

  Future<void> _pullCloudUpdates() async {
    developer.log('Pulling cloud updates to local DB...', name: 'SyncService');
    final db = await _dbService.database;

    // *** SIMULATION: Pulling data from a cloud API ***
    // In a real app, you would make a network request to get updates.
    // We will simulate receiving an update for 'Product A'.
    developer.log('Simulating API call to pull cloud updates.', name: 'SyncService');
    final cloudUpdates = {
      'products': [
        {
          'id': 1, // Assuming 'Product A' has id 1
          'name': 'Product A (Cloud Updated)',
          'price': 12.50, // Price updated in the cloud
          'quantity': 95, // Quantity updated in the cloud
          'last_modified': DateTime.now().toIso8601String(),
          'sync_status': 'synced'
        }
      ]
    };

    // Process updates for products
    final products = cloudUpdates['products'];
    if (products != null) {
      for (var product in products) {
        await db.insert(
          'products',
          product as Map<String, Object?>,
          conflictAlgorithm: ConflictAlgorithm.replace, // This will update if the record exists
        );
      }
      developer.log('Pulled and updated ${products.length} product records.', name: 'SyncService');
    }
    developer.log('Finished pulling cloud updates.', name: 'SyncService');
  }
}
