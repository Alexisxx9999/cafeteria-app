import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'cafeteria.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        price REAL NOT NULL,
        is_active INTEGER DEFAULT 1,
        sync_status TEXT DEFAULT 'PENDIENTE',
        user_id TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE sales (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL,
        quantity INTEGER NOT NULL,
        total REAL NOT NULL,
        date TEXT NOT NULL,
        user_id TEXT,
        sync_status TEXT DEFAULT 'PENDIENTE',
        FOREIGN KEY (product_id) REFERENCES products (id)
      )
    ''');

    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        description TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        date TEXT NOT NULL,
        user_id TEXT,
        sync_status TEXT DEFAULT 'PENDIENTE'
      )
    ''');

    await db.execute('''
      CREATE TABLE supplies (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        description TEXT NOT NULL,
        quantity REAL NOT NULL,
        unit TEXT NOT NULL,
        cost REAL NOT NULL,
        date TEXT NOT NULL,
        user_id TEXT,
        sync_status TEXT DEFAULT 'PENDIENTE'
      )
    ''');

    // Insert default products
    await _insertDefaultProducts(db);
  }

  Future<void> _insertDefaultProducts(Database db) async {
    final products = [
      // COMIDAS
      ['Bolón', 'COMIDAS', 1.25],
      ['Bolón mixto', 'COMIDAS', 1.50],
      ['Empanada de viento', 'COMIDAS', 0.50],
      ['Huma', 'COMIDAS', 0.80],
      ['Tamal', 'COMIDAS', 1.00],
      ['Empapizza', 'COMIDAS', 1.50],
      ['Tigrillo', 'COMIDAS', 3.50],
      ['Motepillo', 'COMIDAS', 2.40],
      ['Empanada de verde', 'COMIDAS', 0.75],
      ['Quimbolito', 'COMIDAS', 0.75],
      ['Empanada pizza', 'COMIDAS', 1.50],
      ['Huevo frito', 'COMIDAS', 0.35],
      // BEBIDAS
      ['Café', 'BEBIDAS', 0.70],
      ['Morocho', 'BEBIDAS', 1.00],
      ['Chocolate', 'BEBIDAS', 1.25],
      ['Café con leche', 'BEBIDAS', 1.25],
      ['Jugo', 'BEBIDAS', 1.00],
      ['Batido', 'BEBIDAS', 1.50],
      ['Agua aromática', 'BEBIDAS', 0.60],
    ];

    for (final product in products) {
      await db.insert('products', {
        'name': product[0],
        'category': product[1],
        'price': product[2],
        'is_active': 1,
        'sync_status': 'PENDIENTE',
        'user_id': null,
      });
    }
  }

  // Métodos para productos
  Future<int> insertProduct(Map<String, dynamic> product) async {
    Database db = await database;
    return await db.insert('products', product);
  }

  Future<List<Map<String, dynamic>>> getProducts() async {
    Database db = await database;
    return await db.query('products', where: 'is_active = ?', whereArgs: [1]);
  }

  Future<int> updateProduct(int id, Map<String, dynamic> product) async {
    Database db = await database;
    return await db.update(
      'products',
      product,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteProduct(int id) async {
    Database db = await database;
    return await db.update(
      'products',
      {'is_active': 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Métodos para ventas
  Future<int> insertSale(Map<String, dynamic> sale) async {
    Database db = await database;
    return await db.insert('sales', sale);
  }

  Future<List<Map<String, dynamic>>> getSales() async {
    Database db = await database;
    return await db.query('sales');
  }

  // Métodos para gastos
  Future<int> insertExpense(Map<String, dynamic> expense) async {
    Database db = await database;
    return await db.insert('expenses', expense);
  }

  Future<List<Map<String, dynamic>>> getExpenses() async {
    Database db = await database;
    return await db.query('expenses');
  }

  Future<int> updateExpense(int id, Map<String, dynamic> expense) async {
    Database db = await database;
    return await db.update(
      'expenses',
      expense,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteExpense(int id) async {
    Database db = await database;
    return await db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }

  // Métodos para insumos
  Future<int> insertSupply(Map<String, dynamic> supply) async {
    Database db = await database;
    return await db.insert('supplies', supply);
  }

  Future<List<Map<String, dynamic>>> getSupplies() async {
    Database db = await database;
    return await db.query('supplies');
  }

  Future<int> updateSupply(int id, Map<String, dynamic> supply) async {
    Database db = await database;
    return await db.update(
      'supplies',
      supply,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteSupply(int id) async {
    Database db = await database;
    return await db.delete('supplies', where: 'id = ?', whereArgs: [id]);
  }

  // Métodos para sincronización
  Future<List<Map<String, dynamic>>> getPendingSync(String table) async {
    Database db = await database;
    return await db.query(
      table,
      where: 'sync_status = ?',
      whereArgs: ['PENDIENTE'],
    );
  }

  Future<void> markAsSynced(String table, int id) async {
    Database db = await database;
    await db.update(
      table,
      {'sync_status': 'SINCRONIZADO'},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
