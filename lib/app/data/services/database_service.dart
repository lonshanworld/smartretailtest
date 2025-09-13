import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<DatabaseService> init() async {
    await database;
    return this;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'inventory.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        password TEXT NOT NULL,
        last_modified TEXT NOT NULL,
        sync_status TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        quantity INTEGER NOT NULL,
        last_modified TEXT NOT NULL,
        sync_status TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE sales(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        total REAL NOT NULL,
        createdAt TEXT NOT NULL,
        last_modified TEXT NOT NULL,
        sync_status TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE sale_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sale_id INTEGER NOT NULL,
        product_id INTEGER NOT NULL,
        quantity INTEGER NOT NULL,
        price REAL NOT NULL,
        last_modified TEXT NOT NULL,
        sync_status TEXT NOT NULL,
        FOREIGN KEY (sale_id) REFERENCES sales(id),
        FOREIGN KEY (product_id) REFERENCES products(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE staff(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        role TEXT NOT NULL,
        last_modified TEXT NOT NULL,
        sync_status TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE promotions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        discount REAL NOT NULL,
        last_modified TEXT NOT NULL,
        sync_status TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE notifications(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        is_read INTEGER NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL,
        last_modified TEXT NOT NULL,
        sync_status TEXT NOT NULL
      )
    ''');

    await _insertMasterAccount(db);
    await _insertSampleData(db);
  }

  Future<void> _insertMasterAccount(Database db) async {
    final now = DateTime.now().toIso8601String();
    await db.insert('users', {
      'username': 'master',
      'password': 'password',
      'last_modified': now,
      'sync_status': 'new'
    });
  }

  Future<void> _insertSampleData(Database db) async {
    final now = DateTime.now().toIso8601String();
    final batch = db.batch();

    // Products
    final products = [
      {'name': 'Laptop', 'price': 1200.0, 'quantity': 50},
      {'name': 'Mouse', 'price': 25.0, 'quantity': 200},
      {'name': 'Keyboard', 'price': 75.0, 'quantity': 150},
      {'name': 'Monitor', 'price': 300.0, 'quantity': 100},
      {'name': 'Webcam', 'price': 50.0, 'quantity': 75},
      {'name': 'Microphone', 'price': 80.0, 'quantity': 60},
      {'name': 'Headphones', 'price': 150.0, 'quantity': 90},
      {'name': 'Desk Chair', 'price': 250.0, 'quantity': 40},
      {'name': 'Standing Desk', 'price': 500.0, 'quantity': 30},
      {'name': 'Notebook', 'price': 5.0, 'quantity': 500},
    ];
    for (var product in products) {
      batch.insert('products', {...
        product,
        'last_modified': now,
        'sync_status': 'new'
      });
    }

    // Staff
    final staff = [
      {'name': 'Alice Johnson', 'role': 'Manager'},
      {'name': 'Bob Williams', 'role': 'Sales Associate'},
      {'name': 'Charlie Brown', 'role': 'Sales Associate'},
      {'name': 'Diana Miller', 'role': 'Inventory Clerk'},
    ];
    for (var member in staff) {
      batch.insert('staff', {...
        member,
        'last_modified': now,
        'sync_status': 'new'
      });
    }

    // Promotions
    final promotions = [
      {'name': 'Black Friday Sale', 'discount': 0.25},
      {'name': 'Summer Clearance', 'discount': 0.50},
      {'name': 'New Customer Discount', 'discount': 0.10},
    ];
    for (var promo in promotions) {
      batch.insert('promotions', {...
        promo,
        'last_modified': now,
        'sync_status': 'new'
      });
    }

    // Sales and Sale Items
    final sales = [
      {'total': 1225.0, 'createdAt': now},
      {'total': 375.0, 'createdAt': now},
    ];

    batch.insert('sales', {...
      sales[0],
      'last_modified': now,
      'sync_status': 'new'
    });
    batch.insert('sale_items', {
      'sale_id': 1,
      'product_id': 1, // Laptop
      'quantity': 1,
      'price': 1200.0,
      'last_modified': now,
      'sync_status': 'new'
    });
    batch.insert('sale_items', {
      'sale_id': 1,
      'product_id': 2, // Mouse
      'quantity': 1,
      'price': 25.0,
      'last_modified': now,
      'sync_status': 'new'
    });

    batch.insert('sales', {...
      sales[1],
      'last_modified': now,
      'sync_status': 'new'
    });
    batch.insert('sale_items', {
      'sale_id': 2,
      'product_id': 3, // Keyboard
      'quantity': 2,
      'price': 75.0,
      'last_modified': now,
      'sync_status': 'new'
    });
     batch.insert('sale_items', {
      'sale_id': 2,
      'product_id': 4, // Monitor
      'quantity': 1,
      'price': 300.0,
      'last_modified': now,
      'sync_status': 'new'
    });

    // Notifications
    final notifications = [
      {
        'title': 'Welcome to the Inventory App!',
        'body': 'Manage your inventory with ease.',
        'createdAt': now
      },
      {
        'title': 'New Products Added',
        'body': 'Check out the latest additions to our product list.',
        'createdAt': now
      },
    ];
    for (var notification in notifications) {
      batch.insert('notifications', {
        ...notification,
        'is_read': 0,
        'last_modified': now,
        'sync_status': 'new'
      });
    }

    await batch.commit(noResult: true);
  }
}
