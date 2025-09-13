import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:myapp/app/data/models/enums.dart';

part 'stock_history.freezed.dart';
part 'stock_history.g.dart';

@freezed
class StockHistory with _$StockHistory {
  const factory StockHistory({
    required int id,
    int? providerUserId,
    int? recipientUserId,
    required StockHistoryType stockHistoryType,
    required DeliveryType deliveryType,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _StockHistory;

  factory StockHistory.fromJson(Map<String, dynamic> json) =>
      _$StockHistoryFromJson(json);
}
