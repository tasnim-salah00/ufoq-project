import 'package:ofuq/core/api/api_keys.dart';

class classes_model {
  final int id;
  final String name;

  classes_model({
    required this.id,
    required this.name,
  });

  factory classes_model.fromJson(Map<String, dynamic> json) {
    return classes_model(
      id: json[api_keys.id],
      name: json[api_keys.name],
    );
  }
}
