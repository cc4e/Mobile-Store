import 'package:flutter/material.dart';
import 'package:rzmh_store/di/injection.dart';
import '../../core/services/image_service.dart';
import '../../models/product/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../controllers/cubits/cart/cart_cubit.dart';

class ProductDetailsPage extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final imageService = sl<ImageService>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.productName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          /// Product Image
          Expanded(
            flex: 4,
            child: SizedBox(
              width: double.infinity,
              child: Image.network(
                imageService.getImageUrl(
                  bucket: 'products',
                  fileName: product.imageName,
                ),
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return const Center(
                    child: Icon(Icons.image_not_supported_outlined, size: 80),
                  );
                },
              ),
            ),
          ),

          /// Product Information
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.productName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B5E3C),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          /// Add To Cart Button
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await context.read<CartCubit>().addToCart(product);

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).hideCurrentSnackBar();

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.productName} added to cart'),
                        behavior: SnackBarBehavior.floating,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.shopping_cart_outlined),
                  label: const Text(
                    'Add to Cart',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
