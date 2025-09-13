// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StockHistoryImpl _$$StockHistoryImplFromJson(Map<String, dynamic> json) =>
    _$StockHistoryImpl(
      id: (json['id'] as num).toInt(),
      providerUserId: (json['providerUserId'] as num?)?.toInt(),
      recipientUserId: (json['recipientUserId'] as num?)?.toInt(),
      stockHistoryType: $enumDecode(
        _$StockHistoryTypeEnumMap,
        json['stockHistoryType'],
      ),
      deliveryType: $enumDecode(_$DeliveryTypeEnumMap, json['deliveryType']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$$StockHistoryImplToJson(_$StockHistoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'providerUserId': instance.providerUserId,
      'recipientUserId': instance.recipientUserId,
      'stockHistoryType': _$StockHistoryTypeEnumMap[instance.stockHistoryType]!,
      'deliveryType': _$DeliveryTypeEnumMap[instance.deliveryType]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };

const _$StockHistoryTypeEnumMap = {
  StockHistoryType.checkOut: 'checkOut',
  StockHistoryType.stockIn: 'stockIn',
};

const _$DeliveryTypeEnumMap = {
  DeliveryType.inPerson: 'inPerson',
  DeliveryType.online: 'online',
  DeliveryType.delivery: 'delivery',
};
