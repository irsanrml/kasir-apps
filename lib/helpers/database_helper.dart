import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:tugas5/model/produk_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('kasir_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _onCreateDB);
  }

  Future<void> _onCreateDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        image TEXT,
        price REAL NOT NULL,
        unit TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        trx_id TEXT NOT NULL,
        created_at TEXT NOT NULL,
        total_amount REAL NOT NULL,
        pay_amount REAL NOT NULL,
        change_amount REAL NOT NULL
      )
    ''');
  }

  Future<int> createProduct(ProdukModel product) async {
    final db = await database;
    return await db.insert('products', product.toMap());
  }

  Future<List<ProdukModel>> readProducts() async {
    final db = await database;

    final List<Map<String, dynamic>> items = await db.query(
      'products', orderBy: 'id DESC',
    );

    return List.generate(items.length, (index) => ProdukModel.fromMap(items[index]),
    );
  }
  Future<int> updateProduct(ProdukModel product) async{
    final db = await database;

    return await db.update('products', product.toMap(), where: 'id = ?',
    whereArgs: [product.id],
    );
  }
  Future<int> deleteProduct(int id) async {
    final db = await database;
    
    return await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }
}
