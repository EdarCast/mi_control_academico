class Course {
  String name;
  List<double> grades;

  Course({required this.name, List<double>? grades}) : grades = grades ?? [];

  double get average {
    if (grades.isEmpty) return 0;
    return grades.reduce((a, b) => a + b) / grades.length;
  }

  String get range {
    final p = average;
    if (p >= 90) return 'Sobresaliente';
    if (p >= 70) return 'Aprobado';
    return 'Reprobado';
  }
}
