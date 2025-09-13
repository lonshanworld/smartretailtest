// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StockImpl _$$StockImplFromJson(Map<String, dynamic> json) => _$StockImpl(
  id: (json['id'] as num).toInt(),
  inventoryId: (json['inventoryId'] as num).toInt(),
  shopWareHouseId: (json['shopWareHouseId'] as num).toInt(),
  itemId: (json['itemId'] as num).toInt(),
  profitPrice: (json['profitPrice'] as num).toDouble(),
  taxRate: (json['taxRate'] as num).toDouble(),
);

Map<String, dynamic> _$$StockImplToJson(_$StockImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'inventoryId': instance.inventoryId,
      'shopWareHouseId': instance.shopWareHouseId,
      'itemId': instance.itemId,
      'profitPrice': instance.profitPrice,
      'taxRate': instance.taxRate,
    };
