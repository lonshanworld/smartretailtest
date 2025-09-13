import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:myapp/app/data/models/enums.dart';

part 'promotion.freezed.dart';
part 'promotion.g.dart';

@freezed
class Promotion with _$Promotion {
  const factory Promotion({
    required int id,
    required String title,
    String? description,
    required PromotionType promotionType,
    required PromotionLevel promotionLevel,
    required double value,
    int? minItemCount,
    double? minPriceAmount,
    int? maxItemCount,
    double? maxPriceAmount,
    required DateTime startTime,
    required DateTime endTime,
    @Default(PromotionStatus.inactive) PromotionStatus activeStatus,
    int? couponId,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _Promotion;

  factory Promotion.fromJson(Map<String, dynamic> json) =>
      _$PromotionFromJson(json);
}
