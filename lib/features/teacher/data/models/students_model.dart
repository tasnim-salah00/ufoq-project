import 'package:ofuq/core/api/api_keys.dart';

class student_model {
  final int id;
  final String name;
  final String? profile_image;
  final String grade_level;
  final String section_name;

  student_model({
    required this.id,
    required this.name,
    required this.profile_image,
    required this.grade_level,
    required this.section_name,
  });

  factory student_model.fromJson(Map<String, dynamic> json) {
    return student_model(
      id: json[api_keys.id],
      name: json[api_keys.name],
      profile_image: json[api_keys.profile_image],
      grade_level: json[api_keys.grade_level],
      section_name: json[api_keys.section_name]
    );
  }
}
