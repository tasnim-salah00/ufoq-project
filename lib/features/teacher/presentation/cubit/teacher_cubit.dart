import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ofuq/features/teacher/data/repositories/teacher_repository.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_state.dart';
import '../../../../core/cache/cache_helper.dart';
import '../../../../core/cache/service_locator.dart';

class teacher_cubit extends Cubit<teacher_state> {
  final teacher_repository teacher_repo = locator<teacher_repository>();

  teacher_cubit() : super(init_teacher());

  Future<void> get_profile_home_cub() async {
    emit(loading_prof_home());
    final result = await teacher_repo.get_profile_home_rep();
    result.fold(
          (failure_message) {
        emit(failure_prof_home(message: failure_message));
      },
          (homeProfileModel) {
        emit(success_prof_home(home_prof_mod: homeProfileModel));
      },
    );
  }

  Future<void> get_calender_cub() async {
    emit(loading_calender());
    final result = await teacher_repo.get_calendar_rep();
    result.fold(
      (failure) {
        emit(failure_calender(message: failure));
      },
      (calender_list) {
        emit(success_calender(periods: calender_list));
      },
    );
  }

  Future<void> get_classrooms_cub() async {
    emit(loading_classrooms());
    final result = await teacher_repo.get_classrooms_rep();
    result.fold(
      (failure) {
        emit(failure_classroomos(message: failure));
      },
      (classroom_list) {
        emit(success_classrooms(classromms: classroom_list));
      },
    );
  }

  Future<void> get_subclasses_cub(int class_id) async {
    emit(loading_subclasses());
    final result = await teacher_repo.get_subclasses_rep(class_id);
    result.fold(
      (failure) {
        emit(failure_subclasses(message: failure));
      },
      (subclasses_list) {
        emit(success_subclasses(subclass_list: subclasses_list));
      },
    );
  }

  Future<void> get_students_cub(int classroom_id, int subclass_id) async {
    emit(loading_student());
    final result =
        await teacher_repo.get_students_rep(classroom_id, subclass_id);
    result.fold(
      (failure) {
        emit(failure_student(message: failure));
      },
      (students_list) {
        emit(success_student(students_list: students_list));
      },
    );
  }

  Future<void> get_teacher_profile_cub() async {
    emit(loading_teacher_profile());
    final result = await teacher_repo.get_teacher_profile_rep();
    result.fold(
      (failure) => emit(failure_teacher_profile(message: failure)),
      (data) => emit(success_teacher_profile(teacherProfileModel: data)),
    );
  }

  Future<void> upload_profile_image_cub(XFile picked_image) async {
    if (state is success_teacher_profile) {
      final currentModel =
          (state as success_teacher_profile).teacherProfileModel;
      final result = await teacher_repo.upload_profile_image_rep(picked_image);
      result.fold(
        (failure_message) {
          emit(success_teacher_profile(teacherProfileModel: currentModel));
        },
        (success_message) async {
          await get_teacher_profile_cub();
        },
      );
    }
  }

  Future<void> upload_homework_cub({
    required int subclass_id,
    required String title,
    required String due_date,
    required XFile homework_file,
    required String description,
  }) async {
    emit(loading_upload_homework());
    final result = await teacher_repo.upload_homework_rep(
      subclass_id: subclass_id,
      title: title,
      due_date: due_date,
      homework_file: homework_file,
      description: description,
    );
    result.fold(
      (failure_message) {
        emit(failure_upload_homework(message: failure_message));
      },
      (success_message) {
        emit(success_upload_homework(message: success_message));
      },
    );
  }

  Future<void> get_homeworks_cub() async {
    emit(loading_my_homework());
    final result = await teacher_repo.get_homeworks_rep();
    result.fold(
      (failure_message) {
        emit(failure_my_homework(message: failure_message));
      },
      (homeworkListModel) {
        emit(success_my_homework(homework_list_mod: homeworkListModel));
      },
    );
  }

  Future<void> get_pending_submissions_cub() async {
    emit(loading_pending_submissions());
    final result = await teacher_repo.get_pending_submissions_rep();

    result.fold(
          (failure) {
        emit(failure_pending_submissions(message: failure));
      },
          (data) {
        emit(success_pending_submissions(pendingSubmissions: data));
      },
    );
  }

  Future<void> post_grade_homework_cub({
    required String grade,
    required String full_mark,
    required String id,
  }) async {
    emit(loading_grade_homework());
    final result = await teacher_repo.post_grade_homework_rep(
      grade: grade,
      full_mark: full_mark,
      id: id,
    );
    result.fold(
          (failure) {
        emit(failure_grade_homework(failure));
      },
          (success_message) {
        emit(success_grade_homework(success_message));
      },
    );
  }

  Future<void> get_graded_homeworks_cub() async {
    emit(loading_graded_homeworks());
    final result = await teacher_repo.get_graded_homeworks_rep();
    result.fold(
      (failure_message) {
        emit(failure_graded_homeworks(message: failure_message));
      },
      (gradedHomeworkListModel) {
        emit(success_graded_homeworks(
            graded_homework_mod: gradedHomeworkListModel));
      },
    );
  }

  Future<void> get_attendance_cub(
    String current_teacher_name,
    int month_id,
  ) async {
    emit(loading_attendance());
    final result = await teacher_repo.get_attendance_rep(current_teacher_name,month_id);
    result.fold(
      (failure) {
        emit(failure_attendance(message: failure));
      },
      (filtered_periods) {
        emit(success_attendance(periods: filtered_periods));
      },
    );
  }
}
