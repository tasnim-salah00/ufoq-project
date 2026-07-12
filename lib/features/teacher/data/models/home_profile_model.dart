import '../../../../core/api/api_keys.dart';

class home_profile_model {
  final String status;
  final String teacher_name;
  final String? profile_image;
  final String specialization;

  home_profile_model({
    required this.status,
    required this.teacher_name,
    required this.profile_image,
    required this.specialization,
  });

  factory home_profile_model.fromJson(Map<String, dynamic> json) {
    return home_profile_model(
      status: json[api_keys.status],
      teacher_name: json[api_keys.data][api_keys.teacher_name],
      profile_image: json[api_keys.data][api_keys.profile_image],
      specialization: json[api_keys.data][api_keys.specialization],
    );
  }
}
