import 'package:myapp/app/data/models/enums/all_enums.dart';

class Promotion {
  int? id;
  String? name;
  String? description;
  PromotionLevel? promotionLevel;
  PromotionType? promotionType;
  PromotionStatus? status;
  DateTime? startDate;
  DateTime? endDate;
  double? discountValue;
  int? createdBy;

  Promotion({
    this.id,
    this.name,
    this.description,
    this.promotionLevel,
    this.promotionType,
    this.status,
    this.startDate,
    this.endDate,
    this.discountValue,
    this.createdBy,
  });

  factory Promotion.fromJson(Map<String, dynamic> json) {
    return Promotion(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      promotionLevel: json['promotionLevel'] != null ? PromotionLevel.values.firstWhere((e) => e.toString() == 'PromotionLevel.' + json['promotionLevel']) : null,
      promotionType: json['promotionType'] != null ? PromotionType.values.firstWhere((e) => e.toString() == 'PromotionType.' + json['promotionType']) : null,
      status: json['status'] != null ? PromotionStatus.values.firstWhere((e) => e.toString() == 'PromotionStatus.' + json['status']) : null,
      startDate: json['startDate'] != null ? DateTime.parse(json['startDate']) : null,
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      discountValue: json['discountValue']?.toDouble(),
      createdBy: json['createdBy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'promotionLevel': promotionLevel?.toString().split('.').last,
      'promotionType': promotionType?.toString().split('.').last,
      'status': status?.toString().split('.').last,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'discountValue': discountValue,
      'createdBy': createdBy,
    };
  }
}
