class PendingSubmissionModel {
  final String status;
  final String message;
  final List<PendingSubmissionData> data;

  PendingSubmissionModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PendingSubmissionModel.fromJson(Map<String, dynamic> json) {
    return PendingSubmissionModel(
      status: json['status'],
      message: json['message'],
      data: List<PendingSubmissionData>.from(
          json['data'].map((x) => PendingSubmissionData.fromJson(x))),
    );
  }
}

class PendingSubmissionData {
  final int homework_id;
  String? max_grade;
  final String title;
  final String student_name;
  final String student_class;
  final String student_subclass;
  final String status;
  final String? submitted_file_url;
  final String submitted_at;
  String? manual_grade;

  PendingSubmissionData({
    required this.homework_id,
    this.max_grade,
    required this.title,
    required this.student_name,
    required this.student_class,
    required this.student_subclass,
    required this.status,
    this.submitted_file_url,
    required this.submitted_at,
    this.manual_grade,
  });

  factory PendingSubmissionData.fromJson(Map<String, dynamic> json) {
    return PendingSubmissionData(
      homework_id: json['homework_id'],
      max_grade: json['max_grade'],
      title: json['title'],
      student_name: json['student_name'],
      student_class: json['student_class'],
      student_subclass: json['student_subclass'],
      status: json['status'],
      submitted_file_url: json['submitted_file_url'],
      submitted_at: json['submitted_at'],
    );
  }
}
