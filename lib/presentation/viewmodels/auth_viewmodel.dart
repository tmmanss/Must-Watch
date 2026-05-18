import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/repositories/auth_repository.dart';
import 'base_viewmodel.dart';

class AuthViewModel extends BaseViewModel {
  final AuthRepository repository;

  AuthViewModel(this.repository);

  User? get user => repository.currentUser;

  Stream<User?> get authStateChanges => repository.authStateChanges;

  Future<void> login(String email, String password) async {
    await execute(() async {
      await repository.login(email, password);
    });
  }

  Future<void> register(String email, String password) async {
    await execute(() async {
      await repository.register(email, password);
    });
  }

  Future<void> logout() async {
    await repository.logout();
  }
}
