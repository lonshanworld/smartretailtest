class PromotionDetail {
  int? id;
  int? promotionId;
  List<int>? appliedItem;
  int? buyX;
  int? getY;
  int? forY;
  double? thresholdAmount;
  String? requiredItem;

  PromotionDetail({
    this.id,
    this.promotionId,
    this.appliedItem,
    this.buyX,
    this.getY,
    this.forY,
    this.thresholdAmount,
    this.requiredItem,
  });

  factory PromotionDetail.fromJson(Map<String, dynamic> json) {
    return PromotionDetail(
      id: json['id'],
      promotionId: json['promotionId'],
      appliedItem: json['appliedItem']?.cast<int>(),
      buyX: json['buyX'],
      getY: json['getY'],
      forY: json['forY'],
      thresholdAmount: json['thresholdAmount']?.toDouble(),
      requiredItem: json['requiredItem'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'promotionId': promotionId,
      'appliedItem': appliedItem,
      'buyX': buyX,
      'getY': getY,
      'forY': forY,
      'thresholdAmount': thresholdAmount,
      'requiredItem': requiredItem,
    };
  }
}
