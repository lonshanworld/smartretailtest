import 'package:myapp/app/data/models/enums.dart';
import 'package:myapp/app/data/models/user_model.dart';
import 'package:myapp/app/data/models/shop_model.dart';
import 'package:myapp/app/data/models/organization_model.dart';

class Member {
  int? id;
  int? userId;
  User? user;
  String? profileImageUrl;
  MemberRole? memberRole;
  int? shopId;
  Shop? shop;
  int? organizationId;
  Organization? organization;
  String? authenticationEmail;
  String? password;
  String? code;
  String? name;
  String? email;
  String? role;

  Member({
    this.id,
    this.userId,
    this.user,
    this.profileImageUrl,
    this.memberRole = MemberRole.staff,
    this.shopId,
    this.shop,
    this.organizationId,
    this.organization,
    this.authenticationEmail,
    this.password,
    this.code,
    this.name,
    this.email,
    this.role,
  });

  factory Member.fromJson(Map<String, dynamic> json) => Member(
        id: json["id"],
        userId: json["userId"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        profileImageUrl: json["profileImageUrl"],
        memberRole: json["memberRole"] == null ? null : MemberRole.values.byName(json['memberRole']),
        shopId: json["shopId"],
        shop: json["shop"] == null ? null : Shop.fromJson(json["shop"]),
        organizationId: json["organizationId"],
        organization: json["organization"] == null ? null : Organization.fromJson(json["organization"]),
        authenticationEmail: json["authenticationEmail"],
        password: json["password"],
        code: json["code"],
        name: json["name"],
        email: json["email"],
        role: json["role"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "user": user?.toJson(),
        "profileImageUrl": profileImageUrl,
        "memberRole": memberRole?.name,
        "shopId": shopId,
        "shop": shop?.toJson(),
        "organizationId": organizationId,
        "organization": organization?.toJson(),
        "authenticationEmail": authenticationEmail,
        "password": password,
        "code": code,
        "name": name,
        "email": email,
        "role": role,
      };
}
