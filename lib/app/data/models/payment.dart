import 'package:json_annotation/json_annotation.dart';
import 'enums.dart';

part 'payment.g.dart';

@JsonSerializable()
class Payment {
  final int id;
  final int transactionId;
  final double amount;
  final TransactionStatus status;

  Payment({
    required this.id,
    required this.transactionId,
    required this.amount,
    required this.status,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => _$PaymentFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentToJson(this);
}
