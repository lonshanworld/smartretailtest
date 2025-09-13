import 'package:isar/isar.dart';
import 'package:myapp/app/data/models/category.dart';
import 'package:myapp/app/data/models/coupon.dart';
import 'package:myapp/app/data/models/delivery.dart';
import 'package:myapp/app/data/models/invoice.dart';
import 'package:myapp/app/data/models/item.dart';
import 'package:myapp/app/data/models/member.dart';
import 'package:myapp/app/data/models/permission.dart';
import 'package:myapp/app/data/models/promotion.dart';
import 'package:myapp/app/data/models/promotion_history.dart';
import 'package:myapp/app/data/models/role.dart';
import 'package:myapp/app/data/models/role_permission.dart';
import 'package:myapp/app/data/models/shop.dart';
import 'package:myapp/app/data/models/stock_history.dart';
import 'package:myapp/app/data/models/stock_history_item.dart';
import 'package:myapp/app/data/models/supplier.dart';
import 'package:myapp/app/data/models/supplier_item.dart';
import 'package:myapp/app/data/models/transaction.dart';
import 'package:myapp/app/data/models/transaction_item.dart';
import 'package:myapp/app/data/models/unique_item.dart';
import 'package:myapp/app/data/models/user.dart';
import 'package:path_provider/path_provider.dart';

class LocalDbService {
  late final Isar isar;

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open(
      [
        CategorySchema,
        CouponSchema,
        DeliverySchema,
        InvoiceSchema,
        ItemSchema,
        MemberSchema,
        PermissionSchema,
        PromotionSchema,
        PromotionHistorySchema,
        RoleSchema,
        RolePermissionSchema,
        ShopSchema,
        StockHistorySchema,
        StockHistoryItemSchema,
        SupplierSchema,
        SupplierItemSchema,
        TransactionSchema,
        TransactionItemSchema,
        UniqueItemSchema,
        UserSchema,
      ],
      directory: dir.path,
    );
  }
}
