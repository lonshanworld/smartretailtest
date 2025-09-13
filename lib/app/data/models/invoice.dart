import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice.freezed.dart';
part 'invoice.g.dart';

@freezed
class Invoice with _$Invoice {
  const factory Invoice({
    required int id,
    required int stockHistoryId,
    required List<int> promotionIdList,
    required int deliId,
    required int transactionId,
    required double itemTotalPrice,
    required double shopTaxPrice,
    required double grandTotal,
    required double deliPrice,
    required double appliedPromotionPrice,
    required double additionalPromotionPrice,
    required double finalTotal,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);
}
