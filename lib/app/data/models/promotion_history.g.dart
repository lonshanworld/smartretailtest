// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promotion_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PromotionHistoryImpl _$$PromotionHistoryImplFromJson(
  Map<String, dynamic> json,
) => _$PromotionHistoryImpl(
  id: (json['id'] as num).toInt(),
  promotionId: (json['promotionId'] as num).toInt(),
  transactionId: (json['transactionId'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
);

Map<String, dynamic> _$$PromotionHistoryImplToJson(
  _$PromotionHistoryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'promotionId': instance.promotionId,
  'transactionId': instance.transactionId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'deletedAt': instance.deletedAt?.toIso8601String(),
};
