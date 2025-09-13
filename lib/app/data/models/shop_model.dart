class Shop {
  int? id;

  Shop({this.id});

  factory Shop.fromJson(Map<String, dynamic> json) => Shop(
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };
}