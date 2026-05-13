import 'package:hive/hive.dart';
import '../../domain/entities/watch_item.dart';
import 'base_viewmodel.dart';

class WatchlistViewModel extends BaseViewModel {
  final Box box = Hive.box('watchlist');

  List<WatchItem> get items {
    final data = box.values.toList();
    return data.map((e) => WatchItem.fromJson(Map.from(e))).toList();
  }

  bool isInWatchlist(int id) {
    return box.containsKey(id);
  }

  void toggle(WatchItem item) {
    if (box.containsKey(item.id)) {
      box.delete(item.id);
    } else {
      box.put(item.id, item.toJson());
    }
    notifyListeners();
  }
}