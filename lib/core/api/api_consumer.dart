abstract class ApiConsumer {
  Future<dynamic> post({
    required String baseURL,
    required dynamic data,
    required String id,
  });

  Future<dynamic> patch({
    required String baseURL,
    required dynamic data,
    required String id,
  });

  Future<bool> delete({
    required String baseURL,
    required String id,
  });

  Future<dynamic> get({
    required String baseURL,
    required String id,
  });
}
