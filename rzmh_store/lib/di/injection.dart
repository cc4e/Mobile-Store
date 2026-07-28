import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:rzmh_store/controllers/cubits/cart/cart_cubit.dart';
import 'package:rzmh_store/data/local/cart_local_data_source.dart';
import 'package:rzmh_store/repositories/cart_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../controllers/cubits/auth/auth_cubit.dart';
import '../data/local/auth_local_data_source.dart';
import '../data/remote/auth_remote_data_source.dart';
import '../repositories/auth_repository.dart';
import '../controllers/cubits/product/product_cubit.dart';
import '../core/database/database_service.dart';
import '../core/network/network_service.dart';
import '../core/services/image_service.dart';
import '../core/services/supabase_service.dart';
import '../core/services/sync_manager.dart';
import '../data/local/product_local_data_source.dart';
import '../data/remote/product_remote_data_source.dart';
import '../data/sync/product_sync_service.dart';
import '../repositories/product_repository.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  // ==========================================================
  // External
  // ==========================================================

  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  sl.registerLazySingleton<InternetConnection>(() => InternetConnection());

  // ==========================================================
  // Core Services
  // ==========================================================

  sl.registerLazySingleton<SupabaseService>(
    () => SupabaseService(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<DatabaseService>(() => DatabaseService());

  sl.registerLazySingleton<NetworkService>(
    () => NetworkService(sl<InternetConnection>()),
  );

  sl.registerLazySingleton<ImageService>(
    () => ImageService(sl<SupabaseService>()),
  );
  // ====================
  // Cart
  // ====================

  sl.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSource(sl()),
  );

  sl.registerLazySingleton<CartRepository>(() => CartRepository(sl()));

  sl.registerFactory<CartCubit>(() => CartCubit(sl()));
  // ==========================================================
  // Data Sources
  // ==========================================================

  sl.registerLazySingleton<ProductLocalDataSource>(
    () => ProductLocalDataSource(sl<DatabaseService>()),
  );

  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSource(sl<SupabaseService>()),
  );

  // ==========================================================
  // Sync Services
  // ==========================================================

  sl.registerLazySingleton<ProductSyncService>(
    () => ProductSyncService(
      remoteDataSource: sl<ProductRemoteDataSource>(),
      localDataSource: sl<ProductLocalDataSource>(),
    ),
  );

  sl.registerLazySingleton<SyncManager>(
    () => SyncManager(productSyncService: sl<ProductSyncService>()),
  );

  // ==========================================================
  // Repositories
  // ==========================================================

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepository(
      localDataSource: sl<ProductLocalDataSource>(),
      remoteDataSource: sl<ProductRemoteDataSource>(),
      networkService: sl<NetworkService>(),
    ),
  );

  // ==========================================================
  // Cubits
  // ==========================================================

  sl.registerFactory<ProductCubit>(
    () => ProductCubit(
      repository: sl<ProductRepository>(),
      syncManager: sl<SyncManager>(),
    ),
  );
  // ==========================================================
  // Authentication
  // ==========================================================

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(sl<SupabaseService>()),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      localDataSource: sl<AuthLocalDataSource>(),
    ),
  );

  sl.registerFactory<AuthCubit>(() => AuthCubit(sl<AuthRepository>()));
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(sl<DatabaseService>()),
  );
}
