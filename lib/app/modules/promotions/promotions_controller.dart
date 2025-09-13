import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../data/models/promotion_model.dart';

class PromotionsController extends GetxController {
  final promotions = <Promotion>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Fetch promotions from a repository or service
    // For now, let's add some dummy data
    promotions.assignAll([
      Promotion(
        id: '1',
        name: '10% Off on All Items',
        description: 'Get 10% off on all items',
        discountType: 'percentage',
        discountValue: 10,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 30)),
        isActive: true,
      ),
      Promotion(
        id: '2',
        name: '5\$ Off on Orders Above 50\$',
        description: 'Get 5\$ off on orders above 50\$',
        discountType: 'fixed',
        discountValue: 5,
        minOrderValue: 50,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 60)),
        isActive: true,
      ),
    ]);
  }

  void addPromotion(Promotion promotion) {
    promotions.add(promotion);
  }

  void togglePromotionStatus(Promotion promotion) {
    promotion.isActive = !promotion.isActive;
    promotions.refresh();
  }

  String formatPrice(double price) {
    final currencyFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
    return currencyFormat.format(price);
  }

  String formatDate(DateTime date) {
    final dateFormat = DateFormat.yMd();
    return dateFormat.format(date);
  }
}
