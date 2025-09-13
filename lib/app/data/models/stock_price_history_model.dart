import 'package:myapp/app/data/models/stock_model.dart';

class StockPriceHistory {
  int? id;
  int? stockId;
  Stock? stock;
  double? timeProfitPrice;
  double? timeTaxRate;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  StockPriceHistory({
    this.id,
    this.stockId,
    this.stock,
    this.timeProfitPrice,
    this.timeTaxRate,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory StockPriceHistory.fromJson(Map<String, dynamic> json) =>
      StockPriceHistory(
        id: json["id"],
        stockId: json["stockId"],
        stock: json["stock"] == null ? null : Stock.fromJson(json["stock"]),
        timeProfitPrice: json["timeProfitPrice"]?.toDouble(),
        timeTaxRate: json["timeTaxRate"]?.toDouble(),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        deletedAt: json["deletedAt"] == null
            ? null
            : DateTime.parse(json["deletedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "stockId": stockId,
        "stock": stock?.toJson(),
        "timeProfitPrice": timeProfitPrice,
        "timeTaxRate": timeTaxRate,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "deletedAt": deletedAt?.toIso8601String(),
      };
}
