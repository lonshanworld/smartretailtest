import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_history_item.freezed.dart';
part 'stock_history_item.g.dart';

@freezed
class StockHistoryItem with _$StockHistoryItem {
  const factory StockHistoryItem({
    required int id,
    required int stockHistoryId,
    required int stockId,
    required List<int> uniqueItemList,
    required int count,
    required double originalPrice,
    required double sellPrice,
  }) = _StockHistoryItem;

  factory StockHistoryItem.fromJson(Map<String, dynamic> json) =>
      _$StockHistoryItemFromJson(json);
}
