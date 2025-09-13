// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_history_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StockHistoryItemImpl _$$StockHistoryItemImplFromJson(
  Map<String, dynamic> json,
) => _$StockHistoryItemImpl(
  id: (json['id'] as num).toInt(),
  stockHistoryId: (json['stockHistoryId'] as num).toInt(),
  stockId: (json['stockId'] as num).toInt(),
  uniqueItemList: (json['uniqueItemList'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  count: (json['count'] as num).toInt(),
  originalPrice: (json['originalPrice'] as num).toDouble(),
  sellPrice: (json['sellPrice'] as num).toDouble(),
);

Map<String, dynamic> _$$StockHistoryItemImplToJson(
  _$StockHistoryItemImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'stockHistoryId': instance.stockHistoryId,
  'stockId': instance.stockId,
  'uniqueItemList': instance.uniqueItemList,
  'count': instance.count,
  'originalPrice': instance.originalPrice,
  'sellPrice': instance.sellPrice,
};
