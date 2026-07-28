// ignore_for_file: depend_on_referenced_packages

import 'package:postgrest/postgrest.dart';

import '../../core/errors/exceptions.dart';
import '../../core/services/supabase_service.dart';
import '../../models/product/product_model.dart';

class ProductRemoteDataSource {
  final SupabaseService supabaseService;

  const ProductRemoteDataSource(this.supabaseService);

  Future<List<ProductModel>> getProducts({
    required int page,
    required int limit,
  }) async {
    try {
      final from = (page - 1) * limit;
      final to = from + limit - 1;

      final response = await supabaseService.client
          .from('products')
          .select()
          .order('id')
          .range(from, to);

      return response
          .map<ProductModel>((json) => ProductModel.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<ProductModel?> getProductById(int id) async {
    try {
      final response = await supabaseService.client
          .from('products')
          .select()
          .eq('id', id)
          .maybeSingle();

      if (response == null) {
        return null;
      }

      return ProductModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addProduct(ProductModel product) async {
    try {
      await supabaseService.client.from('products').insert(product.toJson());
    } on PostgrestException {
      throw ServerException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<void> updateProduct(ProductModel product) async {
    try {
      await supabaseService.client
          .from('products')
          .update(product.toJson())
          .eq('id', product.id);
    } on PostgrestException {
      throw ServerException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await supabaseService.client.from('products').delete().eq('id', id);
    } on PostgrestException {
      throw ServerException();
    } catch (_) {
      throw UnknownException();
    }
  }
}
