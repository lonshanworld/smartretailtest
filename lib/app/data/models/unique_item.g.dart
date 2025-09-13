// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unique_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UniqueItemImpl _$$UniqueItemImplFromJson(Map<String, dynamic> json) =>
    _$UniqueItemImpl(
      id: (json['id'] as num).toInt(),
      itemId: (json['itemId'] as num).toInt(),
      qrCode: json['qrCode'] as String?,
      isSold: json['isSold'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$$UniqueItemImplToJson(_$UniqueItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'qrCode': instance.qrCode,
      'isSold': instance.isSold,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
