import 'package:hive/hive.dart';
import 'package:what_to_watch/data/models/media_info_model/media_info_model.dart';

abstract class WatchlistLocalDataSource {
  List<MediaInfoModel> getAll();

  MediaInfoModel? getById(int id);

  Future<void> save(MediaInfoModel model);

  Future<void> delete(int id);

  Future<void> saveAll(List<MediaInfoModel> models);

  Future<void> clearAll();
}

class WatchlistLocalDataSourceImpl implements WatchlistLocalDataSource {
  final Box _box;

  WatchlistLocalDataSourceImpl(this._box);

  @override
  List<MediaInfoModel> getAll() {
    return _box.values
        .map((e) => MediaInfoModel.fromHive(Map.from(e as Map)))
        .toList();
  }

  @override
  MediaInfoModel? getById(int id) {
    final raw = _box.get(id);
    if (raw == null) return null;
    return MediaInfoModel.fromHive(Map.from(raw as Map));
  }

  @override
  Future<void> save(MediaInfoModel model) async {
    await _box.put(model.id, model.toHive());
  }

  @override
  Future<void> delete(int id) async {
    await _box.delete(id);
  }

  @override
  Future<void> saveAll(List<MediaInfoModel> models) async {
    final entries = {for (final m in models) m.id: m.toHive()};
    await _box.putAll(entries);
  }

  @override
  Future<void> clearAll() async {
    await _box.clear();
  }
}
