import 'package:dio/dio.dart';
import 'app_error.dart';

class ErrorMapper {
  static AppError map(Object e) {
    if (e is DioException) {
      if (e.type == DioExceptionType.connectionError) {
        return AppError(
          message: "No internet connection",
          details: e.message,
        );
      }

      if (e.response?.statusCode == 401) {
        return AppError(
          message: "Invalid API key",
          details: e.response.toString(),
        );
      }

      if (e.response?.statusCode == 404) {
        return AppError(
          message: "Data not found",
        );
      }

      return AppError(
        message: "Network error",
        details: e.message,
      );
    }

    return AppError(
      message: "Unexpected error",
      details: e.toString(),
    );
  }
}