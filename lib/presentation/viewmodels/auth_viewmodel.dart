import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository repository;

  AuthViewModel(this.repository);

  bool isLoading = false;
  String? error;

  User? get user => repository.currentUser;

  Stream<User?> get authStateChanges =>
      repository.authStateChanges;

  Future<void> login(
      String email,
      String password,
      ) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await repository.login(email, password);
    } on FirebaseAuthException catch (e) {
      error = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(
      String email,
      String password,
      ) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await repository.register(email, password);
    } on FirebaseAuthException catch (e) {
      error = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await repository.logout();
  }
}