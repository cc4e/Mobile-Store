import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static const String _databaseName = 'rzmh_store.db';
  static const int _databaseVersion = 2;

  Database? _database;

  /// Returns the database instance.
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  /// Initializes the database.
  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();

    final path = join(databasePath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
CREATE TABLE products(
  id INTEGER PRIMARY KEY,
  product_name TEXT NOT NULL,
  gender TEXT NOT NULL,
  master_category TEXT NOT NULL,
  sub_category TEXT NOT NULL,
  article_type TEXT NOT NULL,
  base_colour TEXT NOT NULL,
  season TEXT NOT NULL,
  year INTEGER NOT NULL,
  usage TEXT NOT NULL,
  price REAL NOT NULL,
  image_name TEXT NOT NULL,
  created_at TEXT,
  updated_at TEXT
)
''');

    await db.execute('''
CREATE TABLE cart_items(
  product_id INTEGER PRIMARY KEY,
  product_name TEXT NOT NULL,
  image_name TEXT NOT NULL,
  price REAL NOT NULL,
  quantity INTEGER NOT NULL
)
''');

    await db.execute('''
CREATE TABLE user(
  id TEXT PRIMARY KEY,
  email TEXT NOT NULL,
  full_name TEXT,
  phone TEXT,
  avatar_url TEXT,
  created_at TEXT
)
''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
CREATE TABLE cart_items(
  product_id INTEGER PRIMARY KEY,
  product_name TEXT NOT NULL,
  image_name TEXT NOT NULL,
  price REAL NOT NULL,
  quantity INTEGER NOT NULL
)
''');
    }
  }

  /// Closes the database.
  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
