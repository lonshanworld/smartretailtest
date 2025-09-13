// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SupplierItemImpl _$$SupplierItemImplFromJson(Map<String, dynamic> json) =>
    _$SupplierItemImpl(
      id: (json['id'] as num).toInt(),
      supplierId: (json['supplierId'] as num).toInt(),
      itemId: (json['itemId'] as num).toInt(),
    );

Map<String, dynamic> _$$SupplierItemImplToJson(_$SupplierItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'supplierId': instance.supplierId,
      'itemId': instance.itemId,
    };
