// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemDetailImpl _$$ItemDetailImplFromJson(Map<String, dynamic> json) =>
    _$ItemDetailImpl(
      id: (json['id'] as num).toInt(),
      itemId: (json['itemId'] as num).toInt(),
      currentOriginalPrice: (json['currentOriginalPrice'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ItemDetailImplToJson(_$ItemDetailImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'currentOriginalPrice': instance.currentOriginalPrice,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
