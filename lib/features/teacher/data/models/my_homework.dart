class my_homework {
  final String title;
  final String description;
  final String dueDate;
  final int? maxGrade;
  final String? homeworkFileUrl;
  final String subclassName;
  final String classroomName;
  final String createdAt;

  my_homework({
    required this.title,
    required this.description,
    required this.dueDate,
    this.maxGrade,
    this.homeworkFileUrl,
    required this.subclassName,
    required this.classroomName,
    required this.createdAt,
  });

  factory my_homework.fromJson(Map<String, dynamic> json) {
    return my_homework(
      title: json['title'],
      description: json['description'],
      dueDate: json['due_date'],
      maxGrade: json['max_grade'],
      homeworkFileUrl: json['homework_file_url'],
      subclassName: json['subclass_name'],
      classroomName: json['classroom_name'],
      createdAt: json['created_at'],
    );
  }
}

class HomeworkListResponseModel {
  final String status;
  final List<my_homework> data;

  HomeworkListResponseModel({required this.status, required this.data});

  factory HomeworkListResponseModel.fromJson(Map<String, dynamic> json) {
    return HomeworkListResponseModel(
      status: json['status'],
      data: (json['data'] as List)
          .map((item) => my_homework.fromJson(item))
          .toList(),
    );
  }
}