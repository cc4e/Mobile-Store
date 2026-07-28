import 'package:rzmh_store/core/database/database_service.dart';
import 'package:sqflite/sqflite.dart';

import '../../models/cart/cart_item_model.dart';

class CartLocalDataSource {
  final DatabaseService databaseService;

  const CartLocalDataSource(this.databaseService);

  Future<Database> get _database async => databaseService.database;

  Future<List<CartItemModel>> getCartItems() async {
    final db = await _database;

    final result = await db.query('cart_items', orderBy: 'product_name ASC');

    return result.map((item) => CartItemModel.fromJson(item)).toList();
  }

  Future<void> addToCart(CartItemModel item) async {
    final db = await _database;

    final result = await db.query(
      'cart_items',
      where: 'product_id = ?',
      whereArgs: [item.productId],
      limit: 1,
    );

    if (result.isEmpty) {
      await db.insert('cart_items', item.toJson());
      return;
    }

    final currentItem = CartItemModel.fromJson(result.first);

    await db.update(
      'cart_items',
      {'quantity': currentItem.quantity + 1},
      where: 'product_id = ?',
      whereArgs: [item.productId],
    );
  }

  Future<void> updateQuantity({
    required int productId,
    required int quantity,
  }) async {
    final db = await _database;

    await db.update(
      'cart_items',
      {'quantity': quantity},
      where: 'product_id = ?',
      whereArgs: [productId],
    );
  }

  Future<void> removeFromCart(int productId) async {
    final db = await _database;

    await db.delete(
      'cart_items',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
  }

  Future<void> clearCart() async {
    final db = await _database;

    await db.delete('cart_items');
  }
}
