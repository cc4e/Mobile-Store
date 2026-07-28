import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rzmh_store/controllers/cubits/product/product_cubit.dart';
import 'package:rzmh_store/controllers/cubits/product/product_state.dart';

import 'widgets/product_card.dart';
import 'widgets/product_error_view.dart';
import 'widgets/product_loading_view.dart';

class ProductGrid extends StatefulWidget {
  const ProductGrid({super.key});

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController()..addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<ProductCubit>();

      if (cubit.state is ProductInitial) {
        cubit.loadProducts();
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<ProductCubit>().loadMoreProducts();
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const ProductLoadingView();
        }

        if (state is ProductError) {
          return ProductErrorView(message: state.message);
        }

        if (state is ProductLoaded) {
          if (state.products.isEmpty) {
            return const Center(child: Text('No products found'));
          }

          return GridView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            itemCount:
                state.products.length +
                (state.isLoadingMore || state.loadMoreError != null ? 1 : 0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.62,
            ),
            itemBuilder: (context, index) {
              if (index >= state.products.length) {
                if (state.loadMoreError != null) {
                  return Center(
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<ProductCubit>().retryLoadMore();
                      },
                      child: const Text('Retry'),
                    ),
                  );
                }

                return const Center(child: CircularProgressIndicator());
              }

              return ProductCard(product: state.products[index]);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
