import 'package:what_to_watch/data/datasources/remote/search_remote_datasource.dart';
import 'package:what_to_watch/data/models/search_model/search_model.dart';
import 'package:what_to_watch/domain/repositories/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDatasource remoteDataSource;

  SearchRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<SearchModel>> searchMulti(String query) {
    return remoteDataSource.searchMulti(query);
  }


}