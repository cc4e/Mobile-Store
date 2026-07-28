import 'package:rzmh_store/core/errors/exceptions.dart';
import 'package:rzmh_store/core/services/supabase_service.dart';
import 'package:rzmh_store/models/auth/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRemoteDataSource {
  final SupabaseService supabaseService;

  const AuthRemoteDataSource(this.supabaseService);

  SupabaseClient get _client => supabaseService.client;

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = response.user;

      if (user == null) {
        throw ServerException();
      }

      return UserModel(
        id: user.id,
        email: user.email ?? '',
        createdAt: user.createdAt != null
            ? DateTime.parse(user.createdAt!)
            : null,
      );
    } on AuthException catch (e) {
      throw ServerException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<UserModel> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      print('Email: $email');
      print('Password: $password');
      print('Full Name: $fullName');
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName},
      );

      final user = response.user;

      if (user == null) {
        throw ServerException();
      }

      return UserModel(
        id: user.id,
        email: user.email ?? '',
        fullName: fullName,
        createdAt: user.createdAt != null
            ? DateTime.parse(user.createdAt!)
            : null,
      );
    } on AuthException catch (e, stackTrace) {
      print('================ AUTH ERROR ================');
      print('Message: ${e.message}');
      print('Status Code: ${e.statusCode}');
      print('Code: ${e.code}');
      print(stackTrace);
      rethrow;
    } catch (e, stackTrace) {
      print('============== UNKNOWN ERROR ==============');
      print(e);
      print(stackTrace);
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _client.auth.signOut();
    } on AuthException catch (e) {
      throw ServerException();
    } catch (_) {
      throw UnknownException();
    }
  }

  Future<UserModel?> restoreSession() async {
    final user = _client.auth.currentUser;

    if (user == null) {
      return null;
    }

    return UserModel(
      id: user.id,
      email: user.email ?? '',
      fullName: user.userMetadata?['full_name'],
      phone: user.phone,
      avatarUrl: user.userMetadata?['avatar_url'],
      createdAt: user.createdAt == null
          ? null
          : DateTime.parse(user.createdAt!),
    );
  }

  Future<bool> isAuthenticated() async {
    return _client.auth.currentSession != null;
  }
}
