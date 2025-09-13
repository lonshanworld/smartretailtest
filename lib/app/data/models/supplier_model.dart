import 'package:myapp/app/data/models/user_model.dart';

class Supplier {
  int? id;
  int? userId;
  User? user;

  Supplier({
    this.id,
    this.userId,
    this.user,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) => Supplier(
        id: json["id"],
        userId: json["userId"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "user": user?.toJson(),
      };
}
