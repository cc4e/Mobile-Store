import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rzmh_store/models/cart/cart_item_model.dart';
import 'package:rzmh_store/models/product/product_model.dart';
import 'package:rzmh_store/repositories/cart_repository.dart';

import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository repository;

  CartCubit(this.repository) : super(const CartInitial());

  Future<void> loadCart() async {
    try {
      emit(const CartLoading());

      final items = await repository.getCartItems();

      emit(CartLoaded(items));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> addToCart(ProductModel product) async {
    try {
      final item = CartItemModel(
        productId: product.id,
        productName: product.productName,
        imageName: product.imageName,
        price: product.price,
        quantity: 1,
      );

      await repository.addToCart(item);

      await loadCart();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> removeFromCart(int productId) async {
    try {
      await repository.removeFromCart(productId);

      await loadCart();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> updateQuantity({
    required int productId,
    required int quantity,
  }) async {
    try {
      await repository.updateQuantity(productId: productId, quantity: quantity);

      await loadCart();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> clearCart() async {
    try {
      await repository.clearCart();

      await loadCart();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}
