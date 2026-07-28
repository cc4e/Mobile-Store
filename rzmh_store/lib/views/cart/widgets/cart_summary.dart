import 'package:flutter/material.dart';
import 'package:rzmh_store/models/cart/cart_item_model.dart';

class CartSummary extends StatelessWidget {
  final List<CartItemModel> items;

  const CartSummary({super.key, required this.items});

  double get _subtotal {
    return items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  int get _totalItems {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SummaryRow(title: 'Items', value: _totalItems.toString()),

          const SizedBox(height: 12),

          _SummaryRow(
            title: 'Subtotal',
            value: '\$${_subtotal.toStringAsFixed(2)}',
          ),

          const Divider(height: 30),

          _SummaryRow(
            title: 'Total',
            value: '\$${_subtotal.toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String title;
  final String value;
  final bool isTotal;

  const _SummaryRow({
    required this.title,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isTotal ? 18 : 16,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: style),
        Text(value, style: style),
      ],
    );
  }
}
