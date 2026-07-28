import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rzmh_store/controllers/cubits/cart/cart_cubit.dart';
import 'package:rzmh_store/controllers/cubits/cart/cart_state.dart';

import 'widgets/cart_empty.dart';
import 'widgets/cart_item_card.dart';
import 'widgets/cart_summary.dart';
import 'widgets/checkout_button.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart'), centerTitle: true),
      body: BlocBuilder<CartCubit, CartState>(
        // buildWhen: (previous, current) => ,
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CartError) {
            return Center(child: Text(state.message));
          }

          if (state is CartLoaded) {
            if (state.items.isEmpty) {
              return const CartEmpty();
            }

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: CartItemCard(item: state.items[index]),
                      );
                    },
                  ),
                ),

                CartSummary(items: state.items),

                const CheckoutButton(),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
