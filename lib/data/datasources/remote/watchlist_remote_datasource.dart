import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:what_to_watch/data/models/media_info_model/media_info_model.dart';

abstract class WatchlistRemoteDataSource {
  Future<List<MediaInfoModel>> fetchAll(String userId);

  Future<void> save(String userId, MediaInfoModel model);

  Future<void> delete(String userId, int itemId);
}

class WatchlistRemoteDataSourceImpl implements WatchlistRemoteDataSource {
  final FirebaseFirestore _firestore;

  WatchlistRemoteDataSourceImpl(this._firestore);

  CollectionReference _collection(String userId) =>
      _firestore.collection('users').doc(userId).collection('watchlist');

  @override
  Future<List<MediaInfoModel>> fetchAll(String userId) async {
    final snapshot = await _collection(userId).get();
    return snapshot.docs
        .map(
          (doc) =>
              MediaInfoModel.fromFirestore(doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<void> save(String userId, MediaInfoModel model) async {
    await _collection(userId).doc(model.id.toString()).set(model.toFirestore());
  }

  @override
  Future<void> delete(String userId, int itemId) async {
    await _collection(userId).doc(itemId.toString()).delete();
  }
}
