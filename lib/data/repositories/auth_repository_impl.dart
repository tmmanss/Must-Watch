import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<UserCredential> login(
      String email,
      String password,
      ) {
    return remote.login(email, password);
  }

  @override
  Future<UserCredential> register(
      String email,
      String password,
      ) {
    return remote.register(email, password);
  }

  @override
  Future<void> logout() {
    return remote.logout();
  }

  @override
  User? get currentUser => remote.currentUser;

  @override
  Stream<User?> get authStateChanges =>
      remote.authStateChanges;
}