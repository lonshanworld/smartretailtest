import 'package:freezed_annotation/freezed_annotation.dart';

part 'promotion_history.freezed.dart';
part 'promotion_history.g.dart';

@freezed
class PromotionHistory with _$PromotionHistory {
  const factory PromotionHistory({
    required int id,
    required int promotionId,
    required int transactionId,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _PromotionHistory;

  factory PromotionHistory.fromJson(Map<String, dynamic> json) =>
      _$PromotionHistoryFromJson(json);
}
