import 'course.dart';

class Student {
  String name;
  String avatarAsset;
  List<Course> courses;

  Student({required this.name, this.avatarAsset = 'assets/profile.jpg', List<Course>? courses}) : courses = courses ?? [];

  double get overallAverage {
    if (courses.isEmpty) return 0;
    return courses.map((c) => c.average).reduce((a, b) => a + b) / courses.length;
  }

  String get overallRange {
    final p = overallAverage;
    if (p >= 90) return 'Sobresaliente';
    if (p >= 70) return 'Aprobado';
    return 'Reprobado';
  }
}
