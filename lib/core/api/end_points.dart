class EndPoint {
  static String baseUrl = '';
  static String teacher_home_profile = '';
  static String teacher_profile = '';
  

  static String getUserDataEndPoint(id) {
    return "user/get-user/$id";
  }
}

class ApiKey {
  static String status = "status";
  static String error_message = "ErrorMessage";
}
