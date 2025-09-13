import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:myapp/app/data/models/enums.dart';

part 'transaction.freezed.dart';
part 'transaction.g.dart';

@freezed
class Transaction with _$Transaction {
  const factory Transaction({
    required int id,
    required int memberId,
    required int shopId,
    required int createdBy,
    String? description,
    required TransactionStatus transactionStatus,
    required double amount,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);
}
