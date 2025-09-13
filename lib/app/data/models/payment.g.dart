// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Payment _$PaymentFromJson(Map<String, dynamic> json) => Payment(
  id: (json['id'] as num).toInt(),
  transactionId: (json['transactionId'] as num).toInt(),
  amount: (json['amount'] as num).toDouble(),
  status: $enumDecode(_$TransactionStatusEnumMap, json['status']),
);

Map<String, dynamic> _$PaymentToJson(Payment instance) => <String, dynamic>{
  'id': instance.id,
  'transactionId': instance.transactionId,
  'amount': instance.amount,
  'status': _$TransactionStatusEnumMap[instance.status]!,
};

const _$TransactionStatusEnumMap = {
  TransactionStatus.completed: 'completed',
  TransactionStatus.pending: 'pending',
  TransactionStatus.failed: 'failed',
  TransactionStatus.refunded: 'refunded',
  TransactionStatus.cancelled: 'cancelled',
};
