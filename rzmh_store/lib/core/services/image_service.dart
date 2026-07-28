import 'supabase_service.dart';

class ImageService {
  final SupabaseService supabaseService;

  const ImageService(this.supabaseService);

  /// Returns the public URL of an image stored in a Supabase Storage bucket.
  String getImageUrl({required String bucket, required String fileName}) {
    return supabaseService.client.storage
        .from(bucket)
        .getPublicUrl(fileName.trim());
  }
}
