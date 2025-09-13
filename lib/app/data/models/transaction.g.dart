// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionImpl _$$TransactionImplFromJson(Map<String, dynamic> json) =>
    _$TransactionImpl(
      id: (json['id'] as num).toInt(),
      memberId: (json['memberId'] as num).toInt(),
      shopId: (json['shopId'] as num).toInt(),
      createdBy: (json['createdBy'] as num).toInt(),
      description: json['description'] as String?,
      transactionStatus: $enumDecode(
        _$TransactionStatusEnumMap,
        json['transactionStatus'],
      ),
      amount: (json['amount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$$TransactionImplToJson(
  _$TransactionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'memberId': instance.memberId,
  'shopId': instance.shopId,
  'createdBy': instance.createdBy,
  'description': instance.description,
  'transactionStatus': _$TransactionStatusEnumMap[instance.transactionStatus]!,
  'amount': instance.amount,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'deletedAt': instance.deletedAt?.toIso8601String(),
};

const _$TransactionStatusEnumMap = {
  TransactionStatus.completed: 'completed',
  TransactionStatus.pending: 'pending',
  TransactionStatus.failed: 'failed',
  TransactionStatus.refunded: 'refunded',
  TransactionStatus.cancelled: 'cancelled',
};
