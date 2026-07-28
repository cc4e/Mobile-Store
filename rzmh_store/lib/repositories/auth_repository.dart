import 'package:rzmh_store/data/local/auth_local_data_source.dart';
import 'package:rzmh_store/data/remote/auth_remote_data_source.dart';

import '../models/auth/user_model.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  const AuthRepository({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final user = await remoteDataSource.login(email: email, password: password);

    await localDataSource.saveUser(user);

    return user;
  }

  Future<UserModel> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final user = await remoteDataSource.register(
      email: email,
      password: password,
      fullName: fullName,
    );

    await localDataSource.saveUser(user);

    return user;
  }

  Future<void> logout() async {
    await remoteDataSource.logout();
    await localDataSource.clearUser();
  }

  Future<UserModel?> restoreSession() async {
    final remoteUser = await remoteDataSource.restoreSession();

    if (remoteUser == null) {
      await localDataSource.clearUser();
      return null;
    }

    await localDataSource.saveUser(remoteUser);

    return remoteUser;
  }

  Future<bool> isAuthenticated() async {
    final user = await remoteDataSource.restoreSession();
    return user != null;
  }

  Future<UserModel?> getCurrentUser() async {
    return localDataSource.getUser();
  }
}
