import 'package:dio/dio.dart';
import 'package:ofuq/core/cache/cache_helper.dart';
import '../errors/exceptions.dart';
import 'api_consumer.dart';
import 'end_points.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;
  late var response;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = EndPoint.baseUrl;
    dio.options.headers = {
      'Accept': 'application/json',
      "Authorization": "Bearer $saved_token",
    };
    dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));
  }

  @override
  Future<dynamic> get({
    required String URL,
  }) async {
    try {
      response = await dio.get(
        URL,
      );
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
    return response.data;
  }

  @override
  Future<dynamic> post({
    required String URL,
    required dynamic data,
  }) async {
    try {
      final response = await dio.post(
        URL,
        data: data,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future<dynamic> put({
    required String URL,
    required dynamic data,
  }) async {
    try {
      final response = await dio.post(
        URL,
        data: data,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }
}
