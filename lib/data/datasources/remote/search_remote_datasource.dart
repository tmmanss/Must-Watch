import 'package:dio/dio.dart';
import '../../models/search_model/search_model.dart';
import 'base_remote_datasource.dart';

class SearchRemoteDatasource extends BaseRemoteDataSource {
  final Dio dio;

  SearchRemoteDatasource(this.dio);

  Future<List<SearchModel>> searchMulti(String query) async {
    return safeCall(() async {
      final res = await dio.get(
        '/search/multi',
        queryParameters: {'query': query},
      );
      return (res.data['results'] as List)
          .map((e) => SearchModel.fromJson(e))
          .where((e) => e.mediaType != 'person')
          .toList();
    });
  }
}
