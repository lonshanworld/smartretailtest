class Coupon {
  int? id;
  String? couponCode;
  int? usageLimit;
  int? usedCount;

  Coupon({
    this.id,
    this.couponCode,
    this.usageLimit = 0,
    this.usedCount = 0,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) => Coupon(
        id: json["id"],
        couponCode: json["couponCode"],
        usageLimit: json["usageLimit"],
        usedCount: json["usedCount"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "couponCode": couponCode,
        "usageLimit": usageLimit,
        "usedCount": usedCount,
      };
}
