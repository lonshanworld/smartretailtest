// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CouponImpl _$$CouponImplFromJson(Map<String, dynamic> json) => _$CouponImpl(
  id: (json['id'] as num).toInt(),
  couponCode: json['couponCode'] as String,
  usageLimit: (json['usageLimit'] as num?)?.toInt() ?? 0,
  usedCount: (json['usedCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$CouponImplToJson(_$CouponImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'couponCode': instance.couponCode,
      'usageLimit': instance.usageLimit,
      'usedCount': instance.usedCount,
    };
