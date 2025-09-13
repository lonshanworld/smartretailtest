import 'package:myapp/app/data/models/enums.dart';
import 'package:myapp/app/data/models/item_model.dart';

class UniqueItem {
  int? id;
  int? itemId;
  Item? item;
  double? timePrice;
  UniqueItemLocation? uniqueItemLocation;
  String? barCode;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  UniqueItem({
    this.id,
    this.itemId,
    this.item,
    this.timePrice,
    this.uniqueItemLocation = UniqueItemLocation.central,
    this.barCode,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory UniqueItem.fromJson(Map<String, dynamic> json) => UniqueItem(
        id: json["id"],
        itemId: json["itemId"],
        item: json["item"] == null ? null : Item.fromJson(json["item"]),
        timePrice: json["timePrice"]?.toDouble(),
        uniqueItemLocation: json["uniqueItemLocation"] == null ? null : UniqueItemLocation.values.byName(json['uniqueItemLocation']),
        barCode: json["barCode"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        deletedAt: json["deletedAt"] == null
            ? null
            : DateTime.parse(json["deletedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "itemId": itemId,
        "item": item?.toJson(),
        "timePrice": timePrice,
        "uniqueItemLocation": uniqueItemLocation?.name,
        "barCode": barCode,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "deletedAt": deletedAt?.toIso8601String(),
      };
}
