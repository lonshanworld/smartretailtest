import 'package:freezed_annotation/freezed_annotation.dart';

part 'supplier_item.freezed.dart';
part 'supplier_item.g.dart';

@freezed
class SupplierItem with _$SupplierItem {
  const factory SupplierItem({
    required int id,
    required int supplierId,
    required int itemId,
  }) = _SupplierItem;

  factory SupplierItem.fromJson(Map<String, dynamic> json) =>
      _$SupplierItemFromJson(json);
}
