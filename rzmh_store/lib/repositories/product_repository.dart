import 'package:dartz/dartz.dart';

import '../core/errors/exceptions.dart';
import '../core/errors/failures.dart';
import '../core/network/network_service.dart';
import '../data/local/product_local_data_source.dart';
import '../data/remote/product_remote_data_source.dart';
import '../models/product/product_model.dart';

class ProductRepository {
  final ProductLocalDataSource localDataSource;
  final ProductRemoteDataSource remoteDataSource;
  final NetworkService networkService;

  const ProductRepository({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkService,
  });

  Future<Either<Failure, List<ProductModel>>> filterProducts({
    required int page,
    required int limit,
    String? category,
    String? searchQuery,
  }) async {
    try {
      final products = await localDataSource.filterProducts(
        limit: limit,
        offset: (page - 1) * limit,
        category: category,
        searchQuery: searchQuery,
      );

      return Right(products);
    } on CacheException {
      return const Left(CacheFailure());
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  Future<Either<Failure, List<ProductModel>>> getProducts({
    required int page,
    required int limit,
  }) async {
    try {
      if (await networkService.isConnected) {
        final products = await remoteDataSource.getProducts(
          page: page,
          limit: limit,
        );

        await localDataSource.insertProducts(products);

        return Right(products);
      }

      final products = await localDataSource.getProducts(
        limit: limit,
        offset: (page - 1) * limit,
      );

      return Right(products);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on CacheException {
      return const Left(CacheFailure());
    } on ServerException {
      return const Left(ServerFailure());
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  Future<Either<Failure, ProductModel?>> getProductById(int id) async {
    try {
      if (await networkService.isConnected) {
        final product = await remoteDataSource.getProductById(id);

        if (product != null) {
          await localDataSource.insertProduct(product);
        }

        return Right(product);
      }

      final product = await localDataSource.getProductById(id);

      return Right(product);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on CacheException {
      return const Left(CacheFailure());
    } on ServerException {
      return const Left(ServerFailure());
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  Future<Either<Failure, Unit>> addProduct(ProductModel product) async {
    try {
      await remoteDataSource.addProduct(product);
      await localDataSource.insertProduct(product);

      return const Right(unit);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on CacheException {
      return const Left(CacheFailure());
    } on ServerException {
      return const Left(ServerFailure());
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  Future<Either<Failure, Unit>> updateProduct(ProductModel product) async {
    try {
      await remoteDataSource.updateProduct(product);
      await localDataSource.updateProduct(product);

      return const Right(unit);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on CacheException {
      return const Left(CacheFailure());
    } on ServerException {
      return const Left(ServerFailure());
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  Future<Either<Failure, Unit>> deleteProduct(int id) async {
    try {
      await remoteDataSource.deleteProduct(id);
      await localDataSource.deleteProduct(id);

      return const Right(unit);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on CacheException {
      return const Left(CacheFailure());
    } on ServerException {
      return const Left(ServerFailure());
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }
}
