import 'package:bloc/bloc.dart';

import '../../../core/services/sync_manager.dart';
import '../../../models/product/product_model.dart';
import '../../../repositories/product_repository.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repository;
  final SyncManager syncManager;

  ProductCubit({required this.repository, required this.syncManager})
    : super(const ProductInitial());

  final List<ProductModel> _products = [];

  int _page = 1;
  final int _limit = 20;

  bool _hasReachedMax = false;
  bool _isLoading = false;
  bool _isLoadingMore = false;

  String _selectedCategory = 'All';
  String _currentQuery = '';

  Future<void> searchProducts(String query) async {
    if (_isLoading) return;

    _currentQuery = query.trim();

    await _applyFilters();
  }

  Future<void> filterByCategory(String category) async {
    _selectedCategory = category;

    await _applyFilters();
  }

  Future<void> _applyFilters() async {
    if (_isLoading) return;

    _isLoading = true;

    emit(const ProductLoading());

    _page = 1;
    _products.clear();
    _hasReachedMax = false;

    final result = await repository.filterProducts(
      page: _page,
      limit: _limit,
      category: _selectedCategory == 'All' ? null : _selectedCategory,
      searchQuery: _currentQuery.isEmpty ? null : _currentQuery,
    );

    result.fold(
      (failure) {
        emit(ProductError(failure.message));
      },

      (products) {
        _products.addAll(products);

        _hasReachedMax = products.length < _limit;

        emit(
          ProductLoaded(
            products: List.unmodifiable(_products),
            hasReachedMax: _hasReachedMax,
            selectedCategory: _selectedCategory,
          ),
        );
      },
    );
    _isLoading = false;
  }

  Future<void> loadProducts() async {
    if (_isLoading) return;

    _isLoading = true;

    _selectedCategory = 'All';
    _currentQuery = '';

    emit(const ProductLoading());

    _page = 1;
    _hasReachedMax = false;
    _products.clear();

    final result = await repository.getProducts(page: _page, limit: _limit);
    await repository.localDataSource.debugSubCategories();

    result.fold(
      (failure) {
        emit(ProductError(failure.message));
      },

      (products) {
        _products.addAll(products);

        _hasReachedMax = products.length < _limit;

        emit(
          ProductLoaded(
            products: List.unmodifiable(_products),
            hasReachedMax: _hasReachedMax,
            selectedCategory: _selectedCategory,
          ),
        );
      },
    );

    _isLoading = false;
  }

  Future<void> loadMoreProducts() async {
    if (_isLoadingMore || _hasReachedMax) return;
    if (state is! ProductLoaded) return;

    _isLoadingMore = true;
    final currentState = state as ProductLoaded;

    emit(currentState.copyWith(isLoadingMore: true, clearLoadMoreError: true));

    final nextPage = _page + 1;

    final result = (_currentQuery.isNotEmpty || _selectedCategory != 'All')
        ? await repository.filterProducts(
            page: nextPage,
            limit: _limit,
            category: _selectedCategory == 'All' ? null : _selectedCategory,
            searchQuery: _currentQuery.isEmpty ? null : _currentQuery,
          )
        : await repository.getProducts(page: nextPage, limit: _limit);
    result.fold(
      (failure) {
        emit(
          currentState.copyWith(
            isLoadingMore: false,
            loadMoreError: failure.message,
          ),
        );
      },
      (products) {
        _page = nextPage;

        _products.addAll(products);

        if (products.length < _limit) {
          _hasReachedMax = true;
        }

        emit(
          ProductLoaded(
            products: List.unmodifiable(_products),
            hasReachedMax: _hasReachedMax,
            selectedCategory: _selectedCategory,
            isLoadingMore: false,
          ),
        );
      },
    );

    _isLoadingMore = false;
  }

  Future<void> refreshProducts() async {
    if (_currentQuery.isNotEmpty || _selectedCategory != 'All') {
      await _applyFilters();
    } else {
      await loadProducts();
    }
  }

  Future<void> retry() async {
    await refreshProducts();
  }

  Future<void> retryLoadMore() async {
    await loadMoreProducts();
  }

  Future<void> syncProducts() async {
    await syncManager.syncAllProducts(pageSize: _limit);

    await loadProducts();
  }
}
