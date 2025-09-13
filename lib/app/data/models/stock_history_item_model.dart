import 'package:myapp/app/data/models/stock_history_model.dart';
import 'package:myapp/app/data/models/stock_model.dart';

class StockHistoryItem {
  int? id;
  int? stockHistoryId;
  StockHistory? stockHistory;
  int? stockId;
  Stock? stock;
  List<int>? uniqueItemList;
  int? count;
  double? originalPrice;
  double? sellPrice;

  StockHistoryItem({
    this.id,
    this.stockHistoryId,
    this.stockHistory,
    this.stockId,
    this.stock,
    this.uniqueItemList,
    this.count,
    this.originalPrice,
    this.sellPrice,
  });

  factory StockHistoryItem.fromJson(Map<String, dynamic> json) =>
      StockHistoryItem(
        id: json["id"],
        stockHistoryId: json["stockHistoryId"],
        stockHistory: json["stockHistory"] == null
            ? null
            : StockHistory.fromJson(json["stockHistory"]),
        stockId: json["stockId"],
        stock: json["stock"] == null ? null : Stock.fromJson(json["stock"]),
        uniqueItemList: json["uniqueItemList"] == null
            ? []
            : List<int>.from(json["uniqueItemList"]!.map((x) => x)),
        count: json["count"],
        originalPrice: json["originalPrice"]?.toDouble(),
        sellPrice: json["sellPrice"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "stockHistoryId": stockHistoryId,
        "stockHistory": stockHistory?.toJson(),
        "stockId": stockId,
        "stock": stock?.toJson(),
        "uniqueItemList": uniqueItemList == null
            ? []
            : List<dynamic>.from(uniqueItemList!.map((x) => x)),
        "count": count,
        "originalPrice": originalPrice,
        "sellPrice": sellPrice,
      };
}
