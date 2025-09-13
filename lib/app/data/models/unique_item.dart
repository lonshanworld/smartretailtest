import 'package:freezed_annotation/freezed_annotation.dart';

part 'unique_item.freezed.dart';
part 'unique_item.g.dart';

@freezed
class UniqueItem with _$UniqueItem {
  const factory UniqueItem({
    required int id,
    required int itemId,
    String? qrCode,
    required bool isSold,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _UniqueItem;

  factory UniqueItem.fromJson(Map<String, dynamic> json) =>
      _$UniqueItemFromJson(json);
}
