// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceImpl _$$InvoiceImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceImpl(
      id: (json['id'] as num).toInt(),
      stockHistoryId: (json['stockHistoryId'] as num).toInt(),
      promotionIdList: (json['promotionIdList'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      deliId: (json['deliId'] as num).toInt(),
      transactionId: (json['transactionId'] as num).toInt(),
      itemTotalPrice: (json['itemTotalPrice'] as num).toDouble(),
      shopTaxPrice: (json['shopTaxPrice'] as num).toDouble(),
      grandTotal: (json['grandTotal'] as num).toDouble(),
      deliPrice: (json['deliPrice'] as num).toDouble(),
      appliedPromotionPrice: (json['appliedPromotionPrice'] as num).toDouble(),
      additionalPromotionPrice: (json['additionalPromotionPrice'] as num)
          .toDouble(),
      finalTotal: (json['finalTotal'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$$InvoiceImplToJson(_$InvoiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'stockHistoryId': instance.stockHistoryId,
      'promotionIdList': instance.promotionIdList,
      'deliId': instance.deliId,
      'transactionId': instance.transactionId,
      'itemTotalPrice': instance.itemTotalPrice,
      'shopTaxPrice': instance.shopTaxPrice,
      'grandTotal': instance.grandTotal,
      'deliPrice': instance.deliPrice,
      'appliedPromotionPrice': instance.appliedPromotionPrice,
      'additionalPromotionPrice': instance.additionalPromotionPrice,
      'finalTotal': instance.finalTotal,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
