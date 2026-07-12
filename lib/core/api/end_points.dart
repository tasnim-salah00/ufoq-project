class EndPoint {
  static String baseUrl = 'http://76.13.131.115:8000';
  static String teacher_home_profile = '/api/teacher';
  static String teacher_classes = '/api/teacher/classrooms';
  static String teacher_subclasses = '/subclasses';
  static String teacher_students = '/students';
  static String upadate_prfile_image = '/api/updateProfileImage';
  static String teacer_calender = '/api/showTeacherPeriods';
  static String teacher_attendance = '/api/getMyTeacherAttendance';
  static String teacher_profile = '/api/teacher/profile';
  static String teacher_add_homework = '/api/teacher/profile';
  //رفع وظيفة
  static String teacher_upload_homework = '/api/teacher/AddHomework';
  //الوظائف يلي رفعتها
  static String teacher_homework_history = '/api/teacher/myHomework';
  //الوظائف المصححة
  static String teacher_corrected_homework = '/api/teacher/gradedHomework';
  //تصحيح الوظائف
  static String teacher_correcting_homework = '/api/teacher/submitedHomework';
  //الوظائف المستلمة
  static String teacher_recieve_homework = '/api/teacher/submitedHomework';


  }
