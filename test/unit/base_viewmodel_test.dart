import 'package:flutter_test/flutter_test.dart';
import 'package:what_to_watch/presentation/viewmodels/base_viewmodel.dart';
import 'package:what_to_watch/core/errors/app_error.dart';

void main() {
  late BaseViewModel vm;

  setUp(() {
    vm = BaseViewModel();
  });

  group('BaseViewModel', () {
    test('initial state should be non-loading and no error', () {
      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
    });

    test('execute sets loading true then false on success', () async {
      bool loadingStateDuringAction = false;
      
      final action = vm.execute(() async {
        loadingStateDuringAction = vm.isLoading;
      });

      expect(vm.isLoading, isTrue);
      await action;
      expect(vm.isLoading, isFalse);
      expect(loadingStateDuringAction, isTrue);
      expect(vm.error, isNull);
    });

    test('execute sets error on failure', () async {
      final error = AppError(message: 'test error');
      
      await vm.execute(() async {
        throw error;
      });

      expect(vm.isLoading, isFalse);
      expect(vm.error, equals(error));
      expect(vm.error?.message, 'test error');
    });
  });
}
