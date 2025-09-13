// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionItemImpl _$$TransactionItemImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionItemImpl(
  id: (json['id'] as num).toInt(),
  transactionId: (json['transactionId'] as num).toInt(),
  itemId: (json['itemId'] as num).toInt(),
  stockHistoryItemId: (json['stockHistoryItemId'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
  price: (json['price'] as num).toDouble(),
  tax: (json['tax'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$TransactionItemImplToJson(
  _$TransactionItemImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'transactionId': instance.transactionId,
  'itemId': instance.itemId,
  'stockHistoryItemId': instance.stockHistoryItemId,
  'quantity': instance.quantity,
  'price': instance.price,
  'tax': instance.tax,
};
