import 'package:myapp/app/data/models/enums.dart';

class User {
  int? id;
  String? name;
  String? address;
  String? city;
  String? country;
  String? phoneNumber;
  String? dialCode;
  String? email;
  Gender? gender;
  ActivateStatus? activateStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  User({
    this.id,
    this.name,
    this.address,
    this.city,
    this.country,
    this.phoneNumber,
    this.dialCode,
    this.email,
    this.gender = Gender.unspecified,
    this.activateStatus = ActivateStatus.activated,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        address: json["address"],
        city: json["city"],
        country: json["country"],
        phoneNumber: json["phoneNumber"],
        dialCode: json["dialCode"],
        email: json["email"],
        gender: json["gender"] == null ? null : Gender.values.byName(json['gender']),
        activateStatus: json["activateStatus"] == null ? null : ActivateStatus.values.byName(json['activateStatus']),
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
        "name": name,
        "address": address,
        "city": city,
        "country": country,
        "phoneNumber": phoneNumber,
        "dialCode": dialCode,
        "email": email,
        "gender": gender?.name,
        "activateStatus": activateStatus?.name,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "deletedAt": deletedAt?.toIso8601String(),
      };
}
