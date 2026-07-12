import 'package:ofuq/core/api/api_keys.dart';

class ErrorModel {
  final String error_message;

  ErrorModel({required this.error_message});

  factory ErrorModel.fromJson(Map<String, dynamic> jsonData) {
    return ErrorModel(
      error_message: jsonData[api_keys.message],
    );
  }
}
