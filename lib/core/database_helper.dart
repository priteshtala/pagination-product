import 'dart:convert';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqlight_demo/model/product_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'favorites.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await _createTable(db);
      },
    );
  }

  Future<void> _createTable(Database db) async {
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY,
        data TEXT
      )
    ''');
  }

  Future<void> addFavorite(ProductElement product) async {
    if (product.id == null) return;
    final db = await database;
    await db.insert('favorites', {'id': product.id, 'data': jsonEncode(product.toJson())}, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeFavorite(int id) async {
    final db = await database;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> toggleFavorite(ProductElement product) async {
    if (product.id == null) return false;
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favorites', where: 'id = ?', whereArgs: [product.id]);

    if (maps.isEmpty) {
      await addFavorite(product);
      return true;
    } else {
      await removeFavorite(product.id!);
      return false;
    }
  }

  Future<Set<int>> getFavorites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favorites', columns: ['id']);

    return maps.map((map) => map['id'] as int).toSet();
  }

  Future<List<ProductElement>> getAllFavoriteProducts() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favorites');

    return maps.map((map) {
      final dataString = map['data'] as String;
      final jsonMap = jsonDecode(dataString) as Map<String, dynamic>;
      return ProductElement.fromJson(jsonMap);
    }).toList();
  }
}
