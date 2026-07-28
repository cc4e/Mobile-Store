import 'package:equatable/equatable.dart';

import '../../../models/product/product_model.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

final class ProductInitial extends ProductState {
  const ProductInitial();
}

final class ProductLoading extends ProductState {
  const ProductLoading();
}

final class ProductLoaded extends ProductState {
  final List<ProductModel> products;
  final bool hasReachedMax;
  final bool isLoadingMore;
  final String? loadMoreError;

  /// الفئة المختارة حالياً
  final String selectedCategory;

  const ProductLoaded({
    required this.products,
    required this.hasReachedMax,
    required this.selectedCategory,
    this.isLoadingMore = false,
    this.loadMoreError,
  });

  ProductLoaded copyWith({
    List<ProductModel>? products,
    bool? hasReachedMax,
    bool? isLoadingMore,
    String? loadMoreError,
    String? selectedCategory,
    bool clearLoadMoreError = false,
  }) {
    return ProductLoaded(
      products: products ?? this.products,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreError: clearLoadMoreError
          ? null
          : loadMoreError ?? this.loadMoreError,
    );
  }

  @override
  List<Object?> get props => [
    products,
    hasReachedMax,
    selectedCategory,
    isLoadingMore,
    loadMoreError,
  ];
}

final class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object?> get props => [message];
}
