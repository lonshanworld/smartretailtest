// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promotion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PromotionImpl _$$PromotionImplFromJson(Map<String, dynamic> json) =>
    _$PromotionImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      promotionType: $enumDecode(_$PromotionTypeEnumMap, json['promotionType']),
      promotionLevel: $enumDecode(
        _$PromotionLevelEnumMap,
        json['promotionLevel'],
      ),
      value: (json['value'] as num).toDouble(),
      minItemCount: (json['minItemCount'] as num?)?.toInt(),
      minPriceAmount: (json['minPriceAmount'] as num?)?.toDouble(),
      maxItemCount: (json['maxItemCount'] as num?)?.toInt(),
      maxPriceAmount: (json['maxPriceAmount'] as num?)?.toDouble(),
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      activeStatus:
          $enumDecodeNullable(_$PromotionStatusEnumMap, json['activeStatus']) ??
          PromotionStatus.inactive,
      couponId: (json['couponId'] as num?)?.toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$$PromotionImplToJson(_$PromotionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'promotionType': _$PromotionTypeEnumMap[instance.promotionType]!,
      'promotionLevel': _$PromotionLevelEnumMap[instance.promotionLevel]!,
      'value': instance.value,
      'minItemCount': instance.minItemCount,
      'minPriceAmount': instance.minPriceAmount,
      'maxItemCount': instance.maxItemCount,
      'maxPriceAmount': instance.maxPriceAmount,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'activeStatus': _$PromotionStatusEnumMap[instance.activeStatus]!,
      'couponId': instance.couponId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };

const _$PromotionTypeEnumMap = {
  PromotionType.fixed: 'fixed',
  PromotionType.percentage: 'percentage',
};

const _$PromotionLevelEnumMap = {
  PromotionLevel.buyXGetY: 'buyXGetY',
  PromotionLevel.freeShipping: 'freeShipping',
  PromotionLevel.thresholdDiscount: 'thresholdDiscount',
  PromotionLevel.durationDiscount: 'durationDiscount',
  PromotionLevel.categoryDiscount: 'categoryDiscount',
  PromotionLevel.firstTime: 'firstTime',
  PromotionLevel.bundle: 'bundle',
};

const _$PromotionStatusEnumMap = {
  PromotionStatus.active: 'active',
  PromotionStatus.inactive: 'inactive',
};
