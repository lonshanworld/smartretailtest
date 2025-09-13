import 'package:isar/isar.dart';
import 'package:myapp/app/data/models/customer.dart';
import 'package:myapp/app/data/models/product.dart';

part 'order.g.dart';

@collection
class Order {
  Id id = Isar.autoIncrement;

  final customer = IsarLink<Customer>();

  final products = IsarLinks<Product>();

  @Index()
  late DateTime orderDate;

  late double totalAmount;

  @Enumerated(EnumType.name)
  late OrderStatus status;
}

enum OrderStatus {
  pending,
  processing,
  shipped,
  delivered,
  cancelled,
}
