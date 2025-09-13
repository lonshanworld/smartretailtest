import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:myapp/app/data/models/enums.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
class Item with _$Item {
  const factory Item({
    required int id,
    required String name,
    String? description,
    required ItemRole type,
    String? imageUrl,
    int? parentId,
    String? dangerNote,
    String? textNote,
    DateTime? manufactorDate,
    DateTime? expiredDate,
    required int createdBy,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
