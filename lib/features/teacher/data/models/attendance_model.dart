class AttendanceModel {
  String ? status;
  final String teacherName;
  final int year;
  final String month;
  final AttendanceSummary summary;
  final List<AttendanceDay> attendanceDays;

  AttendanceModel({
    this.status,
    required this.teacherName,
    required this.year,
    required this.month,
    required this.summary,
    required this.attendanceDays,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return AttendanceModel(
      status: json['status'],
      teacherName: data['teacher_name'],
      year: data['year'],
      month: data['month'],
      summary: AttendanceSummary.fromJson(data['summary']),
      attendanceDays: (data['attendance_days'] as List)
          .map((i) => AttendanceDay.fromJson(i))
          .toList(),
    );
  }
}

class AttendanceSummary {
  final int totalPresentPeriods;
  int ?totalAbsentWithExcusePeriods;
  final int totalAbsentWithoutExcusePeriods;
  final int totalLatePeriods;
  final int totalPeriodsLogged;

  AttendanceSummary({
    required this.totalPresentPeriods,
    this.totalAbsentWithExcusePeriods,
    required this.totalAbsentWithoutExcusePeriods,
    required this.totalLatePeriods,
    required this.totalPeriodsLogged,
  });

  factory AttendanceSummary.fromJson(Map<String, dynamic> json) {
    return AttendanceSummary(
      totalPresentPeriods: json['total_present_periods'],
      totalAbsentWithExcusePeriods: json['total_absent_with_excuse_periods'],
      totalAbsentWithoutExcusePeriods: json['total_absent_without_excuse_periods'],
      totalLatePeriods: json['total_late_periods'],
      totalPeriodsLogged: json['total_periods_logged'],
    );
  }
}

class AttendanceDay {
  final String date;
  final String dayName;
  final List<Period> periods;

  AttendanceDay({
    required this.date,
    required this.dayName,
    required this.periods,
  });

  factory AttendanceDay.fromJson(Map<String, dynamic> json) {
    return AttendanceDay(
      date: json['date'],
      dayName: json['day_name'],
      periods: (json['periods'] as List)
          .map((i) => Period.fromJson(i))
          .toList(),
    );
  }
}

class Period {
  final PeriodDetails periodDetails;
  final String status;

  Period({
    required this.periodDetails,
    required this.status,
  });

  factory Period.fromJson(Map<String, dynamic> json) {
    return Period(
      periodDetails: PeriodDetails.fromJson(json['period_details']),
      status: json['status'],
    );
  }
}

class PeriodDetails {
  final int id; // هذا هو الـ ID الذي سنقارنه بـ myTeacherId
  final String teacherFullName;
  final String subjectName;
  final String subclassName;
  final String classroomName;
  final String firstTime;
  final String lastTime;
  final String day;

  PeriodDetails({
    required this.id,
    required this.teacherFullName,
    required this.subjectName,
    required this.subclassName,
    required this.classroomName,
    required this.firstTime,
    required this.lastTime,
    required this.day,
  });

  factory PeriodDetails.fromJson(Map<String, dynamic> json) {
    return PeriodDetails(
      id: json['id'],
      teacherFullName: json['teacher_full_name'],
      subjectName: json['subject_name'],
      subclassName: json['subclass_name'],
      classroomName: json['classroom_name'],
      firstTime: json['first_time'],
      lastTime: json['last_time'],
      day: json['day'],
    );
  }
}