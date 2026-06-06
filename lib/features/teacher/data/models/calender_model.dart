class calender_model {
  final String day;
  final String time;
  final String subject;
  final String classroom;

  calender_model({
    required this.day,
    required this.time,
    required this.subject,
    required this.classroom,
  });

  factory calender_model.fromJson(Map<String, dynamic> json) {
    return calender_model(
      day: json['day'],
      time: json['time'],
      subject: json['subject'],
      classroom: json['classroom'],
    );
  }
}
