class teacher_profile_model {
  final double rating;
  final int stars_count;
  final int sections_count;
  final int absences;
  final double deduction;
  final double base_salary;
  final double bonuses;
  final double net_salary;

  teacher_profile_model({
    required this.rating,
    required this.stars_count,
    required this.sections_count,
    required this.absences,
    required this.deduction,
    required this.base_salary,
    required this.bonuses,
    required this.net_salary,
  });

  factory teacher_profile_model.fromJson(Map<String, dynamic> json) {
    return teacher_profile_model(
      rating: json['rating'],
      stars_count: json['stars_count'],
      sections_count: json['sections_count'],
      absences: json['absences'],
      deduction: json['deduction'],
      base_salary: json['base_salary'],
      bonuses: json['bonuses'],
      net_salary: json['net_salary'],
    );
  }
}
