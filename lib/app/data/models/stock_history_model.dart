import 'package:myapp/app/data/models/enums.dart';
import 'package:myapp/app/data/models/user_model.dart';

class StockHistory {
  int? id;
  int? providerUserId;
  User? providerUser;
  int? recipientUserId;
  User? recipientUser;
  StockHistoryType? stockHistoryType;
  DeliveryType? deliveryType;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  StockHistory({
    this.id,
    this.providerUserId,
    this.providerUser,
    this.recipientUserId,
    this.recipientUser,
    this.stockHistoryType,
    this.deliveryType,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory StockHistory.fromJson(Map<String, dynamic> json) => StockHistory(
        id: json["id"],
        providerUserId: json["providerUserId"],
        providerUser: json["providerUser"] == null
            ? null
            : User.fromJson(json["providerUser"]),
        recipientUserId: json["recipientUserId"],
        recipientUser: json["recipientUser"] == null
            ? null
            : User.fromJson(json["recipientUser"]),
        stockHistoryType: json["stockHistoryType"] == null ? null : StockHistoryType.values.byName(json['stockHistoryType']),
        deliveryType: json["deliveryType"] == null ? null : DeliveryType.values.byName(json['deliveryType']),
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
        "providerUserId": providerUserId,
        "providerUser": providerUser?.toJson(),
        "recipientUserId": recipientUserId,
        "recipientUser": recipientUser?.toJson(),
        "stockHistoryType": stockHistoryType?.name,
        "deliveryType": deliveryType?.name,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "deletedAt": deletedAt?.toIso8601String(),
      };
}
