class ShopWareHouse {
  int? id;

  ShopWareHouse({this.id});

  factory ShopWareHouse.fromJson(Map<String, dynamic> json) => ShopWareHouse(
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };
}