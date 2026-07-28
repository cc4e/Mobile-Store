import 'package:flutter/widgets.dart';
import 'package:sqflite/sqflite.dart';

import '../../core/database/database_service.dart';
import '../../core/errors/exceptions.dart';
import '../../models/product/product_model.dart';

class ProductLocalDataSource {
  final DatabaseService databaseService;

  const ProductLocalDataSource(this.databaseService);

  Future<List<ProductModel>> getProducts({
    required int limit,
    required int offset,
  }) async {
    try {
      final Database db = await databaseService.database;

      final result = await db.query(
        'products',
        orderBy: 'id ASC',
        limit: limit,
        offset: offset,
      );

      return result.map((json) => ProductModel.fromJson(json)).toList();
    } on DatabaseException {
      throw CacheException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<ProductModel?> getProductById(int id) async {
    try {
      final Database db = await databaseService.database;

      final result = await db.query(
        'products',
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );

      if (result.isEmpty) {
        return null;
      }

      return ProductModel.fromJson(result.first);
    } on DatabaseException {
      throw CacheException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<void> insertProduct(ProductModel product) async {
    try {
      final Database db = await databaseService.database;

      await db.insert(
        'products',
        product.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } on DatabaseException {
      throw CacheException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<void> insertProducts(List<ProductModel> products) async {
    try {
      final Database db = await databaseService.database;

      final Batch batch = db.batch();

      for (final product in products) {
        batch.insert(
          'products',
          product.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      await batch.commit(noResult: true);
    } on DatabaseException {
      throw CacheException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<void> updateProduct(ProductModel product) async {
    try {
      final Database db = await databaseService.database;

      await db.update(
        'products',
        product.toJson(),
        where: 'id = ?',
        whereArgs: [product.id],
      );
    } on DatabaseException {
      throw CacheException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      final Database db = await databaseService.database;

      await db.delete('products', where: 'id = ?', whereArgs: [id]);
    } on DatabaseException {
      throw CacheException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<void> clearProducts() async {
    try {
      final Database db = await databaseService.database;

      await db.delete('products');
    } on DatabaseException {
      throw CacheException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<List<ProductModel>> filterProducts({
    required int limit,
    required int offset,
    String? category,
    String? searchQuery,
  }) async {
    try {
      final Database db = await databaseService.database;

      final where = <String>[];
      final whereArgs = <dynamic>[];

      if (category != null && category != 'All') {
        where.add('master_category = ?');
        whereArgs.add(category);
      }

      if (searchQuery != null && searchQuery.trim().isNotEmpty) {
        final keyword = '%${searchQuery.toLowerCase()}%';

        where.add(
          '('
          'LOWER(product_name) LIKE ? OR '
          'LOWER(master_category) LIKE ? OR '
          'LOWER(sub_category) LIKE ? OR '
          'LOWER(article_type) LIKE ?'
          ')',
        );

        whereArgs.addAll([keyword, keyword, keyword, keyword]);
      }

      final result = await db.query(
        'products',
        where: where.isEmpty ? null : where.join(' AND '),
        whereArgs: whereArgs.isEmpty ? null : whereArgs,
        orderBy: 'id ASC',
        limit: limit,
        offset: offset,
      );

      print('Search: $searchQuery');
      print('Category: $category');
      print('Rows: ${result.length}');

      for (final row in result.take(5)) {
        print(
          '${row['product_name']} | '
          '${row['sub_category']} | '
          '${row['article_type']}',
        );
      }

      return result.map((json) => ProductModel.fromJson(json)).toList();
    } on DatabaseException {
      throw CacheException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<void> debugSubCategories() async {
    final db = await databaseService.database;
    final result = await db.rawQuery('''
  SELECT master_category, COUNT(*) AS total
  FROM products
  GROUP BY master_category
  ORDER BY master_category
''');

    for (final row in result) {
      debugPrint(row.toString());
    }
    //

    //   final result = await db.rawQuery('''
    //   SELECT sub_category, COUNT(*) AS total
    //   FROM products
    //   GROUP BY sub_category
    //   ORDER BY sub_category
    // ''');

    //   for (final row in result) {
    //     print(row);
    //   }
  }
}
