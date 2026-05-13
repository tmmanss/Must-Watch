import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:what_to_watch/presentation/viewmodels/watchlist_viewmodel.dart';
import 'package:what_to_watch/domain/entities/watch_item.dart';

void main() {
  late WatchlistViewModel vm;
  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp();
    Hive.init(tempDir.path);
    await Hive.openBox('watchlist');
  });

  setUp(() {
    vm = WatchlistViewModel();
  });

  tearDown(() async {
    await Hive.box('watchlist').clear();
  });

  tearDownAll(() async {
    await Hive.close();
    tempDir.deleteSync(recursive: true);
  });

  group('WatchlistViewModel', () {
    final item = WatchItem(
      id: 1,
      title: "Test Movie",
      posterPath: "/test.jpg",
      mediaType: "movie",
      year: "2024",
    );

    test('initial state should be empty', () {
      expect(vm.items, isEmpty);
    });

    test('checking non-existent item returns false', () {
      expect(vm.isInWatchlist(1), isFalse);
    });

    test('Item should be added to watchlist', () {
      vm.toggle(item);

      expect(vm.isInWatchlist(1), isTrue);
      expect(vm.items.length, 1);
      
      final savedItem = vm.items.first;
      expect(savedItem.id, item.id);
      expect(savedItem.title, item.title);
      expect(savedItem.mediaType, item.mediaType);
    });

    test('Item should be removed from watchlist when toggled twice', () {
      vm.toggle(item); // add
      expect(vm.isInWatchlist(1), isTrue);
      
      vm.toggle(item); // remove
      expect(vm.isInWatchlist(1), isFalse);
      expect(vm.items, isEmpty);
    });
  });
}