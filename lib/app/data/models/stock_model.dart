import 'package:myapp/app/data/models/inventory_model.dart';
import 'package:myapp/app/data/models/shop_warehouse_model.dart';
import 'package:myapp/app/data/models/item_model.dart';

class Stock {
  int? id;
  int? inventoryId;
  Inventory? inventory;
  int? shopWareHouseId;
  ShopWareHouse? shopWareHouse;
  int? itemId;
  Item? item;
  double? profitPrice;
  double? taxRate;

  Stock({
    this.id,
    this.inventoryId,
    this.inventory,
    this.shopWareHouseId,
    this.shopWareHouse,
    this.itemId,
    this.item,
    this.profitPrice,
    this.taxRate,
  });

  factory Stock.fromJson(Map<String, dynamic> json) => Stock(
        id: json["id"],
        inventoryId: json["inventoryId"],
        inventory: json["inventory"] == null
            ? null
            : Inventory.fromJson(json["inventory"]),
        shopWareHouseId: json["shopWareHouseId"],
        shopWareHouse: json["shopWareHouse"] == null
            ? null
            : ShopWareHouse.fromJson(json["shopWareHouse"]),
        itemId: json["itemId"],
        item: json["item"] == null ? null : Item.fromJson(json["item"]),
        profitPrice: json["profitPrice"]?.toDouble(),
        taxRate: json["taxRate"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "inventoryId": inventoryId,
        "inventory": inventory?.toJson(),
        "shopWareHouseId": shopWareHouseId,
        "shopWareHouse": shopWareHouse?.toJson(),
        "itemId": itemId,
        "item": item?.toJson(),
        "profitPrice": profitPrice,
        "taxRate": taxRate,
      };
}
