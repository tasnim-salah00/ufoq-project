import 'package:ofuq/features/teacher/data/models/home_profile_model.dart';
import 'package:ofuq/features/teacher/data/models/my_homework.dart';
import 'package:ofuq/features/teacher/data/models/submit_homework.dart';
import 'package:ofuq/features/teacher/data/models/teacher_profile_model.dart';
import 'package:ofuq/features/teacher/data/repositories/teacher_repository.dart';
import '../../data/models/attendance_model.dart';
import '../../data/models/calender_model.dart';
import '../../data/models/classes_model.dart';
import '../../data/models/graded_homework.dart';
import '../../data/models/students_model.dart';
import '../../data/models/subclasses_model.dart';

//home
abstract class teacher_state {}

final class init_teacher extends teacher_state {}

//calender
class loading_calender extends teacher_state {}

class success_calender extends teacher_state {
  final List<calender_model> periods;

  success_calender({required this.periods});
}

class failure_calender extends teacher_state {
  final String message;

  failure_calender({required this.message});
}

//classes
class loading_classrooms extends teacher_state {}

class success_classrooms extends teacher_state {
  final List<classes_model> classromms;

  success_classrooms({required this.classromms});
}

class failure_classroomos extends teacher_state {
  final String message;

  failure_classroomos({required this.message});
}

//subclass
class loading_subclasses extends teacher_state {}

class success_subclasses extends teacher_state {
  final List<subclasses_model> subclass_list;

  success_subclasses({required this.subclass_list});
}

class failure_subclasses extends teacher_state {
  final String message;

  failure_subclasses({required this.message});
}

//student
class loading_student extends teacher_state {}

class success_student extends teacher_state {
  final List<student_model> students_list;

  success_student({required this.students_list});
}

class failure_student extends teacher_state {
  final String message;

  failure_student({required this.message});
}

//teacher_profile
class loading_teacher_profile extends teacher_state {}

class success_teacher_profile extends teacher_state {
  final teacher_profile_model teacherProfileModel;

  success_teacher_profile({required this.teacherProfileModel});
}

class failure_teacher_profile extends teacher_state {
  final String message;

  failure_teacher_profile({required this.message});
}

class loading_prof_home extends teacher_state {}

class success_prof_home extends teacher_state {
  final home_profile_model home_prof_mod;

  success_prof_home({required this.home_prof_mod});
}

class failure_prof_home extends teacher_state {
  final String message;

  failure_prof_home({required this.message});
}

//upload homework
class initial_upload_homework extends teacher_state {}

class loading_upload_homework extends teacher_state {}

class success_upload_homework extends teacher_state {
  final String message;

  success_upload_homework({required this.message});
}

class failure_upload_homework extends teacher_state {
  final String message;

  failure_upload_homework({required this.message});
}

//my homework
final class loading_my_homework extends teacher_state {}

final class success_my_homework extends teacher_state {
  final HomeworkListResponseModel homework_list_mod;

  success_my_homework({required this.homework_list_mod});
}

final class failure_my_homework extends teacher_state {
  final String message;

  failure_my_homework({required this.message});
}

//graded homework
final class loading_graded_homeworks extends teacher_state {}

final class success_graded_homeworks extends teacher_state {
  final GradedHomeworkListModel graded_homework_mod;

  success_graded_homeworks({required this.graded_homework_mod});
}

final class failure_graded_homeworks extends teacher_state {
  final String message;

  failure_graded_homeworks({required this.message});
}

//submit homework
class loading_pending_submissions extends teacher_state {}

class success_pending_submissions extends teacher_state {
  final PendingSubmissionModel pendingSubmissions;

  success_pending_submissions({required this.pendingSubmissions});
}

class failure_pending_submissions extends teacher_state {
  final String message;

  failure_pending_submissions({required this.message});
}

// grade homework
class loading_grade_homework extends teacher_state {}

class success_grade_homework extends teacher_state {
  final String message;

  success_grade_homework(this.message);
}

class failure_grade_homework extends teacher_state {
  final String message;

  failure_grade_homework(this.message);
}

//attendance
class initail_attendance extends teacher_state {}

class loading_attendance extends teacher_state {}

class success_attendance extends teacher_state {
  final List<AttendanceDay> periods;

  success_attendance({required this.periods});
}

class failure_attendance extends teacher_state {
  final String message;

  failure_attendance({required this.message});
}
