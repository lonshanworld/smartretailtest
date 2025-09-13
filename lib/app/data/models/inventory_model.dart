import 'package:myapp/app/data/models/central_warehouse_model.dart';
import 'package:myapp/app/data/models/item_model.dart';

class Inventory {
  int? id;
  int? centralWareHouseId;
  CentralWareHouse? centralWareHouse;
  int? itemId;
  Item? item;

  Inventory({
    this.id,
    this.centralWareHouseId,
    this.centralWareHouse,
    this.itemId,
    this.item,
  });

  factory Inventory.fromJson(Map<String, dynamic> json) => Inventory(
        id: json["id"],
        centralWareHouseId: json["centralWareHouseId"],
        centralWareHouse: json["centralWareHouse"] == null
            ? null
            : CentralWareHouse.fromJson(json["centralWareHouse"]),
        itemId: json["itemId"],
        item: json["item"] == null ? null : Item.fromJson(json["item"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "centralWareHouseId": centralWareHouseId,
        "centralWareHouse": centralWareHouse?.toJson(),
        "itemId": itemId,
        "item": item?.toJson(),
      };
}
