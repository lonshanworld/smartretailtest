import 'package:get/get.dart';
import 'package:myapp/app/data/models/promotion_model.dart';
import 'package:myapp/app/data/services/api_service.dart';

class PromotionsService extends GetxService {
  final ApiService _apiService = Get.find<ApiService>();
  final RxList<Promotion> promotions = <Promotion>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchPromotions();
  }

  Future<void> fetchPromotions() async {
    try {
      final response = await _apiService.getData('/promotions');
      if (response.isOk) {
        promotions.value = (response.body as List)
            .map((promo) => Promotion.fromJson(promo))
            .toList();
      }
    } catch (e) {
      Get.snackbar('Error', 'Could not fetch promotions.');
    }
  }

  Future<void> createPromotion(Promotion promotion) async {
    try {
      final response = await _apiService.postData('/promotions', promotion.toJson());
      if (response.isOk) {
        promotions.add(Promotion.fromJson(response.body));
        Get.back();
        Get.snackbar('Success', 'Promotion created successfully!');
      } else {
        Get.snackbar('Error', 'Failed to create promotion.');
      }
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred.');
    }
  }

  Future<void> updatePromotion(Promotion promotion) async {
    try {
      final response = await _apiService.putData('/promotions/${promotion.id}', promotion.toJson());
      if (response.isOk) {
        final index = promotions.indexWhere((p) => p.id == promotion.id);
        if (index != -1) {
          promotions[index] = promotion;
        }
        Get.back();
        Get.snackbar('Success', 'Promotion updated successfully!');
      } else {
        Get.snackbar('Error', 'Failed to update promotion.');
      }
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred.');
    }
  }

  Future<void> deletePromotion(String id) async {
    try {
      final response = await _apiService.deleteData('/promotions/$id');
      if (response.isOk) {
        promotions.removeWhere((p) => p.id == id);
        Get.snackbar('Success', 'Promotion deleted successfully!');
      } else {
        Get.snackbar('Error', 'Failed to delete promotion.');
      }
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred.');
    }
  }
}
