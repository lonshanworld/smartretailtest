import 'package:myapp/app/data/models/item_model.dart';

class ItemDetail {
  int? id;
  int? itemId;
  Item? item;
  double? currentOriginalPrice;
  DateTime? createdAt;
  DateTime? updatedAt;

  ItemDetail({
    this.id,
    this.itemId,
    this.item,
    this.currentOriginalPrice,
    this.createdAt,
    this.updatedAt,
  });

  factory ItemDetail.fromJson(Map<String, dynamic> json) => ItemDetail(
        id: json["id"],
        itemId: json["itemId"],
        item: json["item"] == null ? null : Item.fromJson(json["item"]),
        currentOriginalPrice: json["currentOriginalPrice"]?.toDouble(),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "itemId": itemId,
        "item": item?.toJson(),
        "currentOriginalPrice": currentOriginalPrice,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
