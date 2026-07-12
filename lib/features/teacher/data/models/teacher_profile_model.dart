import '../../../../core/api/api_keys.dart';

class teacher_profile_model {

  final String teacher_name;
  final String? profile_image;
  final String specialization;
  final String email;
  final String phone_number;
  final int salary_per_session;
  final int total_salary;
  final int avg_rating;

  teacher_profile_model({
    required this.teacher_name,
    required this.profile_image,
    required this.specialization,
    required this.email,
    required this.phone_number,
    required this.salary_per_session,
    required this.total_salary,
    required this.avg_rating,
  });

  factory teacher_profile_model.fromJson(Map<String, dynamic> json) {
    return teacher_profile_model(
      teacher_name: json[api_keys.data][api_keys.techer_name],
      profile_image: json[api_keys.data][api_keys.profile_image],
      specialization: json[api_keys.data][api_keys.specialization],
      email: json[api_keys.data][api_keys.email],
      phone_number: json[api_keys.data][api_keys.phone_number],
      salary_per_session: json[api_keys.data][api_keys.salary_per_session],
      total_salary: json[api_keys.data][api_keys.total_salary],
      avg_rating: json[api_keys.data][api_keys.avg_rating],
    );
  }
}
