// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_price_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StockPriceHistoryImpl _$$StockPriceHistoryImplFromJson(
  Map<String, dynamic> json,
) => _$StockPriceHistoryImpl(
  id: (json['id'] as num).toInt(),
  stockId: (json['stockId'] as num).toInt(),
  timeProfitPrice: (json['timeProfitPrice'] as num).toDouble(),
  timeTaxRate: (json['timeTaxRate'] as num).toDouble(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
);

Map<String, dynamic> _$$StockPriceHistoryImplToJson(
  _$StockPriceHistoryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'stockId': instance.stockId,
  'timeProfitPrice': instance.timeProfitPrice,
  'timeTaxRate': instance.timeTaxRate,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'deletedAt': instance.deletedAt?.toIso8601String(),
};
