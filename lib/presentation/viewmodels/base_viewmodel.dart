import 'package:flutter/material.dart';
import '../../core/errors/app_error.dart';

class BaseViewModel extends ChangeNotifier {
  bool isLoading = false;
  AppError? error;

  Future<void> execute(Future<void> Function() action) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await action();
    } catch (e) {
      error = e as AppError;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
