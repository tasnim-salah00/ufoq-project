import 'package:ofuq/core/api/api_keys.dart';

class subclasses_model {
  final int subclass_id;
  final String subclass_name;
  final String classroom_name;

  subclasses_model({
    required this.subclass_id,
    required this.subclass_name,
    required this.classroom_name,
  });

  factory subclasses_model.fromJson(Map<String, dynamic> json) {
    return subclasses_model(
      subclass_id: json[api_keys.subclass_id],
      subclass_name: json[api_keys.subclass_name],
      classroom_name: json[api_keys.classroom_name],
    );
  }
}
