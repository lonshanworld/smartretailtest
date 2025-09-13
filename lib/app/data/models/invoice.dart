import 'package:isar/isar.dart';

part 'invoice.g.dart';

@collection
class Invoice {
  Id id = Isar.autoIncrement;
}