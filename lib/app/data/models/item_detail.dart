import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_detail.freezed.dart';
part 'item_detail.g.dart';

@freezed
class ItemDetail with _$ItemDetail {
  const factory ItemDetail({
    required int id,
    required int itemId,
    required double currentOriginalPrice,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _ItemDetail;

  factory ItemDetail.fromJson(Map<String, dynamic> json) =>
      _$ItemDetailFromJson(json);
}
