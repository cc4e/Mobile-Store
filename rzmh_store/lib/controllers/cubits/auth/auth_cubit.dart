import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rzmh_store/repositories/auth_repository.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(const AuthInitial());

  Future<void> restoreSession() async {
    try {
      emit(const AuthLoading());

      final user = await repository.restoreSession();

      if (user == null) {
        emit(const Unauthenticated());
        return;
      }

      emit(Authenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      emit(const AuthLoading());

      final user = await repository.login(email: email, password: password);

      emit(Authenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      emit(const AuthLoading());

      final user = await repository.register(
        email: email,
        password: password,
        fullName: fullName,
      );

      emit(Authenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout() async {
    try {
      emit(const AuthLoading());

      await repository.logout();

      emit(const Unauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> checkAuthentication() async {
    final authenticated = await repository.isAuthenticated();

    if (authenticated) {
      await restoreSession();
    } else {
      emit(const Unauthenticated());
    }
  }
}
