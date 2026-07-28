import '../../data/sync/product_sync_service.dart';

class SyncManager {
  final ProductSyncService productSyncService;

  const SyncManager({required this.productSyncService});

  Future<void> syncAllProducts({int pageSize = 50}) async {
    int page = 1;

    while (true) {
      final syncedCount = await productSyncService.syncPage(
        page: page,
        limit: pageSize,
      );

      if (syncedCount < pageSize) {
        break;
      }

      page++;
    }
  }
}
