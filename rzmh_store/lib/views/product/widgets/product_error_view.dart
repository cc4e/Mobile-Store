import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rzmh_store/controllers/cubits/product/product_cubit.dart';

class ProductErrorView extends StatelessWidget {
  final String message;

  const ProductErrorView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),

            const SizedBox(height: 16),

            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                context.read<ProductCubit>().retry();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
