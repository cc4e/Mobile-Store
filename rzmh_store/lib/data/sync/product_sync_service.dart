import '../local/product_local_data_source.dart';
import '../remote/product_remote_data_source.dart';

class ProductSyncService {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;

  const ProductSyncService({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  Future<int> syncPage({required int page, required int limit}) async {
    final products = await remoteDataSource.getProducts(
      page: page,
      limit: limit,
    );

    if (products.isNotEmpty) {
      await localDataSource.insertProducts(products);
    }

    return products.length;
  }
}
