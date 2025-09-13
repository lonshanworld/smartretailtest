import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_price_history.freezed.dart';
part 'stock_price_history.g.dart';

@freezed
class StockPriceHistory with _$StockPriceHistory {
  const factory StockPriceHistory({
    required int id,
    required int stockId,
    required double timeProfitPrice,
    required double timeTaxRate,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _StockPriceHistory;

  factory StockPriceHistory.fromJson(Map<String, dynamic> json) =>
      _$StockPriceHistoryFromJson(json);
}
