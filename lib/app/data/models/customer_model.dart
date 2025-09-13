import 'package:myapp/app/data/models/user_model.dart';

class Customer {
  int? id;
  int? userId;
  User? user;

  Customer({
    this.id,
    this.userId,
    this.user,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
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
