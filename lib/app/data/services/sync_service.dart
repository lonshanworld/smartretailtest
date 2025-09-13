import 'dart:async';
import 'package:get/get.dart';
import 'package:myapp/app/data/services/api_service.dart';
import 'package:myapp/app/data/services/local_db_service.dart';
import 'dart:developer' as developer;

class SyncService extends GetxService {
  final ApiService _apiService = Get.find<ApiService>();
  final LocalDbService _localDbService = Get.find<LocalDbService>();

  Timer? _syncTimer;
  bool _isSyncing = false;

  @override
  void onInit() {
    super.onInit();
    // Start a periodic timer to trigger synchronization every 5 minutes.
    // In a production app, consider a more robust background execution solution.
    _syncTimer = Timer.periodic(const Duration(minutes: 5), (timer) {
      synchronize();
    });
    // Trigger an initial sync on startup
    synchronize();
  }

  @override
  void onClose() {
    _syncTimer?.cancel();
    super.onClose();
  }

  Future<void> synchronize() async {
    if (_isSyncing) {
      developer.log('Sync already in progress. Skipping.', name: 'SyncService');
      return;
    }

    _isSyncing = true;
    developer.log('Starting data synchronization...', name: 'SyncService');

    try {
      await _pushLocalChanges();
      await _pullCloudUpdates();
      developer.log('Synchronization completed successfully.', name: 'SyncService');
    } catch (e, s) {
      developer.log(
        'Synchronization failed.',
        name: 'SyncService',
        error: e,
        stackTrace: s,
      );
    } finally {
      _isSyncing = false;
    }
  }

  Future<void> _pushLocalChanges() async {
    developer.log('Pushing local changes to the cloud...', name: 'SyncService');

    // **Strategy:**
    // 1. Identify all local records that have been created or updated since the last sync.
    //    - This requires a mechanism to track changes. A common approach is to have a
    //      "pending_changes" table in Isar that logs every CUD operation.
    //    - For example: `_localDbService.isar.pendingChanges.where().findAll()`
    //
    // 2. For each pending change, fetch the full record.
    //    - e.g., if change is {entityType: 'Item', entityId: 123}, fetch `Item` with id 123.
    //
    // 3. Send the updated record to the backend via the `ApiService`.
    //    - `_apiService.putData('/items/123', item.toJson())`
    //
    // 4. If the API call is successful, remove the entry from the "pending_changes" table.

    // Placeholder implementation
    // final pendingChanges = await _localDbService.getPendingChanges();
    // for (var change in pendingChanges) {
    //   // ... push logic
    // }
  }

  Future<void> _pullCloudUpdates() async {
    developer.log('Pulling cloud updates to local DB...', name: 'SyncService');

    // **Strategy:**
    // 1. Get the timestamp of the last successful sync. This should be stored locally,
    //    perhaps using shared_preferences or a dedicated table in Isar.
    //    - `final lastSync = await _localDbService.getLastSyncTimestamp();`
    //
    // 2. Request all updates from the backend that have occurred since that timestamp.
    //    - `final updates = await _apiService.getData('/updates?since=$lastSync');`
    //
    // 3. The response should contain a list of new or updated records for each entity type.
    //    - e.g., { "users": [...], "items": [...] }
    //
    // 4. Iterate through the updates and write them to the local Isar database.
    //    - This is a "last-write-wins" conflict resolution strategy. If a record
    //      was modified both locally and on the server, the server's version will
    //      overwrite the local one during the pull.
    //    - `await _localDbService.isar.writeTxn(() async { ... });`
    //
    // 5. After successfully processing all updates, save the new `lastSyncTimestamp` from the server.

    // Placeholder implementation
    // final lastSync = await _getLastSyncTimestamp();
    // final updates = await _apiService.getData('/sync?lastSync=$lastSync');
    // await _localDbService.applyUpdates(updates);
    // await _saveLastSyncTimestamp(updates.newTimestamp);
  }
}
