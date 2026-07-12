import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ofuq/core/api/api_keys.dart';
import 'package:ofuq/core/api/dio_consumer.dart';
import 'package:ofuq/core/api/end_points.dart';
import 'package:ofuq/features/teacher/data/models/attendance_model.dart';
import 'package:ofuq/features/teacher/data/models/calender_model.dart';
import 'package:ofuq/features/teacher/data/models/my_homework.dart';
import 'package:ofuq/features/teacher/data/models/submit_homework.dart';
import 'package:ofuq/features/teacher/data/models/teacher_profile_model.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/classes_model.dart';
import '../models/graded_homework.dart';
import '../models/home_profile_model.dart';
import '../models/students_model.dart';
import '../models/subclasses_model.dart';

class teacher_repository {
  final DioConsumer dio;

  teacher_repository(this.dio);

  Future<Either<String, home_profile_model>> get_profile_home_rep() async {
    try {
      final response = await dio.get(
        URL: EndPoint.baseUrl + EndPoint.teacher_home_profile,
      );
      return Right(home_profile_model.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, List<classes_model>>> get_classrooms_rep() async {
    try {
      final response = await dio.get(
        URL: EndPoint.baseUrl + EndPoint.teacher_classes,
      );
      final List<dynamic> classrooms_raw =
          response[api_keys.classrooms] as List<dynamic>;
      List<classes_model> classrooms = List<classes_model>.from(
        classrooms_raw.map(
          (element) => classes_model.fromJson(element),
        ),
      );
      return Right(classrooms);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, List<subclasses_model>>> get_subclasses_rep(
    dynamic class_id,
  ) async {
    try {
      final response = await dio.get(
        URL:
            '${EndPoint.baseUrl}${EndPoint.teacher_classes}/$class_id${EndPoint.teacher_subclasses}',
      );
      final List<dynamic> subclasses_raw =
          response[api_keys.subclasses] as List<dynamic>;
      List<subclasses_model> sections = List<subclasses_model>.from(
        subclasses_raw.map(
          (element) => subclasses_model.fromJson(element),
        ),
      );
      return Right(sections);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, List<student_model>>> get_students_rep(
    int classroom_id,
    int subclass_id,
  ) async {
    try {
      final response = await dio.get(
        URL:
            '${EndPoint.baseUrl}${EndPoint.teacher_classes}/$classroom_id${EndPoint.teacher_subclasses}/$subclass_id${EndPoint.teacher_students}',
      );
      final List<dynamic> students_raw =
          response[api_keys.students] as List<dynamic>;
      List<student_model> students_list = List<student_model>.from(
        students_raw.map(
          (element) => student_model.fromJson(element),
        ),
      );
      return Right(students_list);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, List<calender_model>>> get_calendar_rep() async {
    try {
      final response = await dio.get(
        URL: EndPoint.baseUrl + EndPoint.teacer_calender,
      );
      List<dynamic> periods_raw = response[api_keys.periods] as List<dynamic>;
      List<calender_model> periods = List<calender_model>.from(
        periods_raw.map(
          (element) => calender_model.fromJson(element),
        ),
      );
      return Right(periods);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, teacher_profile_model>> get_teacher_profile_rep() async {
    try {
      final response = await dio.get(
        URL: '${EndPoint.baseUrl}${EndPoint.teacher_profile}',
      );
      final profile_model = teacher_profile_model.fromJson(response);
      return Right(profile_model);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, String>> upload_profile_image_rep(
      XFile picked_image) async {
    try {
      String originalFileName = picked_image.path.split('/').last.toLowerCase();
      FormData formData = FormData.fromMap({
        '_method': 'PUT',
        'profile_image': await MultipartFile.fromFile(
          picked_image.path,
          filename: originalFileName,
          contentType: DioMediaType('image', 'jpeg'),
        ),
      });
      final response = await dio.post(
        URL: 'http://76.13.131.115:8000/api/updateProfileImage',
        data: formData,
      );
      return Right(response['message']);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, String>> upload_homework_rep({
    required int subclass_id,
    required String title,
    required String due_date,
    required XFile homework_file,
    required String description,
  }) async {
    try {
      String originalFileName =
          homework_file.path.split('/').last.toLowerCase();
      FormData formData = FormData.fromMap({
        api_keys.subclass_id: subclass_id,
        api_keys.title: title,
        api_keys.due_date: due_date,
        api_keys.description: description,
        api_keys.homework_file: await MultipartFile.fromFile(
          homework_file.path,
          filename: originalFileName,
          contentType: DioMediaType('application', 'pdf'),
        ),
      });
      final response = await dio.post(
        URL: '${EndPoint.baseUrl}${EndPoint.teacher_upload_homework}',
        data: formData,
      );
      return Right(response['message']);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, HomeworkListResponseModel>> get_homeworks_rep() async {
    try {
      final response = await dio.get(
        URL: '${EndPoint.baseUrl}${EndPoint.teacher_homework_history}',
      );
      final homeworks_model = HomeworkListResponseModel.fromJson(response);
      return Right(homeworks_model);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, GradedHomeworkListModel>> get_graded_homeworks_rep() async {
    try {
      final response = await dio.get(
        URL:
            '${EndPoint.baseUrl}${EndPoint.teacher_corrected_homework}', // تأكدي من متغير الـ EndPoint للوظائف المصححة
      );
      final graded_model = GradedHomeworkListModel.fromJson(response);
      return Right(graded_model);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, PendingSubmissionModel>> get_pending_submissions_rep() async {
    try {
      final response = await dio.get(
        URL:
            '${EndPoint.baseUrl}${EndPoint.teacher_recieve_homework}', // تأكد من إضافة الـ endpoint الخاص بك هنا
      );
      final pendingModel = PendingSubmissionModel.fromJson(response);
      return Right(pendingModel);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, String>> post_grade_homework_rep({
    required String grade,
    required String full_mark,
    required String id,
  }) async {
    try {
      final response = await dio.post(
        URL:
            '${EndPoint.baseUrl}${EndPoint.teacher_correcting_homework}/$id/grade',
        data: {
          "grade": grade,
          "max_grade": full_mark,
        },
      );
      return Right(response['message']);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }

  Future<Either<String, List<AttendanceDay>>> get_attendance_rep(
    String current_teacher_name,
    int month_id,
  ) async {
    try {
      final response = await dio.get(
        URL:
            '${EndPoint.baseUrl}${EndPoint.teacher_attendance}?month=$month_id',
      );
      AttendanceModel attendanceModel = AttendanceModel.fromJson(response);
      List<AttendanceDay> filteredDays =
          attendanceModel.attendanceDays.where((day) {
        day.periods.removeWhere((period) =>
            period.periodDetails.teacherFullName != current_teacher_name);
        return day.periods.isNotEmpty;
      }).toList();
      return Right(filteredDays);
    } on ServerException catch (e) {
      return Left(e.errModel.error_message);
    }
  }
}
