import 'package:ofuq/core/api/api_keys.dart';

class calender_model {
  final int id;
  final String teacher_full_name;
  final String subject_name;
  final String subclass_name;
  final String classroom_name;
  final String first_time;
  final String last_time;
  final String day;

  calender_model({
    required this.id,
    required this.teacher_full_name,
    required this.subject_name,
    required this.subclass_name,
    required this.classroom_name,
    required this.first_time,
    required this.last_time,
    required this.day,
  });

  factory calender_model.fromJson(Map<String, dynamic> json) {
    return calender_model(
      id: json[api_keys.id],
      teacher_full_name: json[api_keys.teacher_full_name],
      subject_name: json[api_keys.subject_name],
      subclass_name: json[api_keys.subclass_name],
      classroom_name: json[api_keys.classroom_name],
      first_time: json[api_keys.first_time],
      last_time: json[api_keys.last_time],
      day: json[api_keys.day],
    );
  }
}
