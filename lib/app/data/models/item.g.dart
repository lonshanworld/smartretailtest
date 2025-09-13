// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemImpl _$$ItemImplFromJson(Map<String, dynamic> json) => _$ItemImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  description: json['description'] as String?,
  type: $enumDecode(_$ItemRoleEnumMap, json['type']),
  imageUrl: json['imageUrl'] as String?,
  parentId: (json['parentId'] as num?)?.toInt(),
  dangerNote: json['dangerNote'] as String?,
  textNote: json['textNote'] as String?,
  manufactorDate: json['manufactorDate'] == null
      ? null
      : DateTime.parse(json['manufactorDate'] as String),
  expiredDate: json['expiredDate'] == null
      ? null
      : DateTime.parse(json['expiredDate'] as String),
  createdBy: (json['createdBy'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
);

Map<String, dynamic> _$$ItemImplToJson(_$ItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'type': _$ItemRoleEnumMap[instance.type]!,
      'imageUrl': instance.imageUrl,
      'parentId': instance.parentId,
      'dangerNote': instance.dangerNote,
      'textNote': instance.textNote,
      'manufactorDate': instance.manufactorDate?.toIso8601String(),
      'expiredDate': instance.expiredDate?.toIso8601String(),
      'createdBy': instance.createdBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };

const _$ItemRoleEnumMap = {
  ItemRole.category: 'category',
  ItemRole.subCategory: 'subCategory',
  ItemRole.type: 'type',
  ItemRole.item: 'item',
};
