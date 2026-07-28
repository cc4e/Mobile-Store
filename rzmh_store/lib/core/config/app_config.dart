class AppConfig {
  const AppConfig._();

  /// Application
  static const String appName = 'RZMH Store';

  /// Pagination
  static const int productsPerPage = 20;
  static const int prefetchThreshold = 5;

  /// Storage
  static const String productsBucket = 'products';
}
