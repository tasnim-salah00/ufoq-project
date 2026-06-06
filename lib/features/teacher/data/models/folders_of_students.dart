class number_of_classes_model {
  final String number;

  number_of_classes_model({
    required this.number,
  });

  factory number_of_classes_model.fromJson(Map<String, dynamic> json) {
    return number_of_classes_model(
      number: json['number_of_classes'],
    );
  }
}

class only_class_model {
  final String name;
  final String classroom;
  final String section;
  final String picture;

  only_class_model({
    required this.name,
    required this.classroom,
    required this.section,
    required this.picture,
  });

  factory only_class_model.fromJson(Map<String, dynamic> json) {
    return only_class_model(
      name: json['name'],
      classroom: json['classroom'],
      section: json['section'],
      picture: json['picture'],
    );
  }
}
