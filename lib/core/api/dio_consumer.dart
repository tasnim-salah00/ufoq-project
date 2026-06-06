import 'package:dio/dio.dart';
import '../errors/exceptions.dart';
import 'api_consumer.dart';
import 'end_points.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;
  late var response;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = EndPoint.baseUrl;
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
  Future<dynamic> post({
    required String baseURL,
    required dynamic data,
    required String id,
  }) async {
    try {
      final response = await dio.post(
        baseURL + '/' + id,
        data: data,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future<dynamic> patch({
    required String baseURL,
    required dynamic data,
    required String id,
  }) async {
    try {
      final response = await dio.patch(
        baseURL + '/' + id,
        data: data,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future<bool> delete({
    required String baseURL,
    required String id,
  }) async {
    bool isDelete = false;
    try {
      response = await dio.delete(
        baseURL + '/' + id,
      );
      isDelete = true;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
    return isDelete;
  }

  @override
  Future<dynamic> get({
    required String baseURL,
    required String id,
  }) async {
    try {
      response = await dio.get(
        baseURL + '/' + id,
      );
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
    return response.data;
  }
}
