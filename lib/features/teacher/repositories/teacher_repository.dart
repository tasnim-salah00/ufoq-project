import 'package:dartz/dartz.dart';
import 'package:ofuq/core/api/end_points.dart';
import 'package:ofuq/features/teacher/data/models/calender_model.dart';
import 'package:ofuq/features/teacher/data/models/folders_of_students.dart';
import '../../../../core/api/api_consumer.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/home_profile_model.dart';
import '../models/profile_model.dart';

class teacher_repository {
  final ApiConsumer api;

  teacher_repository({required this.api});

  Future<Either<String, home_profile_model>> get_home_profile() async {
    try {
      final response = await api.get(
        baseURL: EndPoint.baseUrl,
        id: '', //هون بدي جيب ال id يلي مخزن باللوكال,
      );
      return Right(home_profile_model.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel.errorMessage);
    }
  }

  Future<Either<String, teacher_profile_model>> get_teacher_profile() async {
    try {
      final response = await api.get(
        baseURL: EndPoint.baseUrl,
        id: '', //هون بدي جيب ال id يلي مخزن باللوكال,
      );
      return Right(teacher_profile_model.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel.errorMessage);
    }
  }

  Future<Either<String, List<calender_model>>> get_teacher_calender() async {
    try {
      final response = await api.get(
        baseURL: EndPoint.baseUrl,
        id: '', //هون بدي جيب ال id يلي مخزن باللوكال,
      );
      List<calender_model> calender_list = response.map(
        (day_in_list) => calender_model.fromJson(day_in_list),
      );
      return Right(calender_list);
    } on ServerException catch (e) {
      return Left(e.errModel.errorMessage);
    }
  }

  Future<Either<String, List<number_of_classes_model>>> get_number_of_class() async {
    try {
      final response = await api.get(
        baseURL: EndPoint.baseUrl,
        id: '', //هون بدي جيب ال id الأستاذ يلي مخزن باللوكال,
      );
      List<number_of_classes_model> classes_list = response.map(
            (day_in_list) => number_of_classes_model.fromJson(day_in_list),
      );
      return Right(classes_list);
    } on ServerException catch (e) {
      return Left(e.errModel.errorMessage);
    }
  }

  Future<Either<String, only_class_model>> get_only_class() async {
    try {
      final response = await api.get(
        baseURL: EndPoint.baseUrl,
        id: '', //هون بدي جيب ال id للأستاذ يلي مخزن باللوكال,
      );
      return Right(only_class_model.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel.errorMessage);
    }
  }

}
