abstract class ApiConsumer {
  Future<dynamic> post({
    required String URL,
    required dynamic data,
  });

  Future<dynamic> get({
    required String URL,
  });

  Future<dynamic> put({
    required String URL,
    required dynamic data,
  });
}
