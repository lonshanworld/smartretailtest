// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InventoryImpl _$$InventoryImplFromJson(Map<String, dynamic> json) =>
    _$InventoryImpl(
      id: (json['id'] as num).toInt(),
      centralWareHouseId: (json['centralWareHouseId'] as num).toInt(),
      itemId: (json['itemId'] as num).toInt(),
    );

Map<String, dynamic> _$$InventoryImplToJson(_$InventoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'centralWareHouseId': instance.centralWareHouseId,
      'itemId': instance.itemId,
    };
