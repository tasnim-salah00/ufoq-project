class home_profile_model {
  final String teacher_name;
  final String subject;
  final String profile_pic;

  home_profile_model({
    required this.teacher_name,
    required this.subject,
    required this.profile_pic,
  });

  factory home_profile_model.fromJson(Map<String, dynamic> json) {
    return home_profile_model(
      teacher_name: json['teacher_name'],
      subject: json['subject'],
      profile_pic: json['profile_path'],
    );
  }
}
