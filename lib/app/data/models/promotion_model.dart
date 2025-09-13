import 'package:freezed_annotation/freezed_annotation.dart';

part 'promotion_model.freezed.dart';
part 'promotion_model.g.dart';

@freezed
class Promotion with _$Promotion {
  const factory Promotion({
    required String id,
    required String name,
    required String description,
    required String discountType, // e.g., 'percentage', 'fixed_amount'
    required double discountValue,
    double? minOrderValue,
    required DateTime startDate,
    required DateTime endDate,
    required bool isActive,
  }) = _Promotion;

  factory Promotion.fromJson(Map<String, dynamic> json) => _$PromotionFromJson(json);
}
