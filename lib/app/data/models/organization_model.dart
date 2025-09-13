class Organization {
  int? id;

  Organization({this.id});

  factory Organization.fromJson(Map<String, dynamic> json) => Organization(
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };
}