import '../../data/models/search_model/search_model.dart';

abstract class SearchRepository {
  Future<List<SearchModel>> searchMulti(String query);

}