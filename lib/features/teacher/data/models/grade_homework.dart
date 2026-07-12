class GradeHomeWork {
  final int id;
  final String title;
  final String subjectName;
  final String teacherName;
  final String description;
  final String homeworkFileUrl;
  final DateTime dueDate;
  final String status;
  final String submittedFileUrl;
  final DateTime submittedAt;
  final String grade;
  final int maxGrade;

  GradeHomeWork({
    required this.id, required this.title, required this.subjectName,
    required this.teacherName, required this.description,
    required this.homeworkFileUrl, required this.dueDate,
    required this.status, required this.submittedFileUrl,
    required this.submittedAt, required this.grade, required this.maxGrade,
  });

  factory GradeHomeWork.fromJson(Map<String, dynamic> json) {
    return GradeHomeWork(
      id: json['id'],
      title: json['title'],
      subjectName: json['subject_name'],
      teacherName: json['teacher_name'],
      description: json['description'],
      homeworkFileUrl: json['homework_file_url'],
      dueDate: DateTime.parse(json['due_date']),
      status: json['status'],
      submittedFileUrl: json['submitted_file_url'],
      submittedAt: DateTime.parse(json['submitted_at']),
      grade: json['grade'],
      maxGrade: json['max_grade'],
    );
  }
}