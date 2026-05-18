import '../../../core/errors/error_mapper.dart';

abstract class BaseRemoteDataSource {
  Future<T> safeCall<T>(Future<T> Function() request) async {
    try {
      return await request();
    } catch (e) {
      throw ErrorMapper.map(e);
    }
  }
}
