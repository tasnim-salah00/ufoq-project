import 'package:ofuq/core/api/api_keys.dart';

class GradedHomeworkModel {
  final int homeworkId;
  final String title;
  final String studentName;
  final String studentClass;
  final String studentSubclass;
  final String status;
  final String? submittedFileUrl;
  final String submittedAt;
  final int grade;
  final int maxGrade;

  GradedHomeworkModel({
    required this.homeworkId,
    required this.title,
    required this.studentName,
    required this.studentClass,
    required this.studentSubclass,
    required this.status,
    this.submittedFileUrl,
    required this.submittedAt,
    required this.grade,
    required this.maxGrade,
  });

  factory GradedHomeworkModel.fromJson(Map<String, dynamic> json) {
    return GradedHomeworkModel(
      homeworkId: json['homework_id'],
      title: json['title'],
      studentName: json['student_name'],
      studentClass: json['student_class'],
      studentSubclass: json['student_subclass'],
      status: json['status'],
      submittedFileUrl: json['submitted_file_url'],
      submittedAt: json['submitted_at'],
      grade: json['grade'],
      maxGrade: json['max_grade'],
    );
  }

}

class GradedHomeworkListModel {
  final String status;
  final String message;
  final List<GradedHomeworkModel> data;

  GradedHomeworkListModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GradedHomeworkListModel.fromJson(Map<String, dynamic> json) {
    return GradedHomeworkListModel(
      status: json[api_keys.status],
      message: json[api_keys.message],
      data: (json[api_keys.data] as List)
          .map((item) => GradedHomeworkModel.fromJson(item))
          .toList(),
    );
  }
}