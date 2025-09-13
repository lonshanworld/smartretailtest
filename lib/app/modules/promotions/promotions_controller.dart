import 'package:get/get.dart';
import 'package:myapp/app/data/models/promotion_model.dart';
import 'package:myapp/app/data/services/promotions_service.dart';

class PromotionsController extends GetxController {
  final PromotionsService _promotionsService = Get.find<PromotionsService>();

  final RxBool isLoading = true.obs;
  final RxList<Promotion> promotions = <Promotion>[].obs;

  @override
  void onInit() {
    super.onInit();
    promotions.bindStream(_promotionsService.promotions.stream);
    isLoading.bindStream(promotions.stream.map((_) => false));
  }

  void deletePromotion(String id) {
    _promotionsService.deletePromotion(id);
  }
}
