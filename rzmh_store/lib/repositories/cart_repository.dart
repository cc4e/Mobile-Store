import '../data/local/cart_local_data_source.dart';
import '../models/cart/cart_item_model.dart';

class CartRepository {
  final CartLocalDataSource localDataSource;

  const CartRepository(this.localDataSource);

  Future<List<CartItemModel>> getCartItems() {
    return localDataSource.getCartItems();
  }

  Future<void> addToCart(CartItemModel item) {
    return localDataSource.addToCart(item);
  }

  Future<void> updateQuantity({required int productId, required int quantity}) {
    return localDataSource.updateQuantity(
      productId: productId,
      quantity: quantity,
    );
  }

  Future<void> removeFromCart(int productId) {
    return localDataSource.removeFromCart(productId);
  }

  Future<void> clearCart() {
    return localDataSource.clearCart();
  }
}
