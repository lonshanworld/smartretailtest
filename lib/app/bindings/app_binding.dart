import 'package:get/get.dart';
import 'package:myapp/app/data/services/api_service.dart';
import 'package:myapp/app/data/services/auth_service.dart';
import 'package:myapp/app/data/services/local_db_service.dart';
import 'package:myapp/app/data/services/stats_service.dart';
import 'package:myapp/app/data/services/sync_service.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiService(), permanent: true);
    Get.put(LocalDbService(), permanent: true);
    Get.lazyPut(() => AuthService(), fenix: true);
    Get.lazyPut(() => SyncService(), fenix: true);
    Get.lazyPut(() => StatsService());
  }
}
