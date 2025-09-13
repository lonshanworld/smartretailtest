import 'package:myapp/app/data/models/enums.dart';
import 'package:myapp/app/data/models/member_model.dart';

class Item {
  int? id;
  String? name;
  String? description;
  ItemRole? type;
  String? imageUrl;
  int? parentId;
  Item? parent;
  String? dangerNote;
  String? textNote;
  DateTime? manufactorDate;
  DateTime? expiredDate;
  int? createdBy;
  Member? createdByMember;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  Item({
    this.id,
    this.name,
    this.description,
    this.type,
    this.imageUrl,
    this.parentId,
    this.parent,
    this.dangerNote,
    this.textNote,
    this.manufactorDate,
    this.expiredDate,
    this.createdBy,
    this.createdByMember,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        type: json["type"] == null ? null : ItemRole.values.byName(json['type']),
        imageUrl: json["imageUrl"],
        parentId: json["parentId"],
        parent: json["parent"] == null ? null : Item.fromJson(json["parent"]),
        dangerNote: json["dangerNote"],
        textNote: json["textNote"],
        manufactorDate: json["manufactorDate"] == null
            ? null
            : DateTime.parse(json["manufactorDate"]),
        expiredDate: json["expiredDate"] == null
            ? null
            : DateTime.parse(json["expiredDate"]),
        createdBy: json["createdBy"],
        createdByMember: json["createdByMember"] == null
            ? null
            : Member.fromJson(json["createdByMember"]),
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
        "description": description,
        "type": type?.name,
        "imageUrl": imageUrl,
        "parentId": parentId,
        "parent": parent?.toJson(),
        "dangerNote": dangerNote,
        "textNote": textNote,
        "manufactorDate": manufactorDate?.toIso8601String(),
        "expiredDate": expiredDate?.toIso8601String(),
        "createdBy": createdBy,
        "createdByMember": createdByMember?.toJson(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "deletedAt": deletedAt?.toIso8601String(),
      };
}
