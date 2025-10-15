import 'package:flutter/material.dart';
import '../models/student.dart';
import '../models/course.dart';
import 'course_page.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Student student = Student(name: 'Edar Castillo', avatarAsset: 'assets/perfil.jpg', courses: [
    Course(name: 'Programacion Mobil II'),
    Course(name: 'Ecologia'),
    Course(name: 'Ingles intermedio alto'),
    Course(name: 'Seminario de hardware'),
    Course(name: 'Programacion de portales web II'),
    Course(name: 'Circuitos logicos'),
    Course(name: 'Fotografia'),
  ]);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Control Académico', style: GoogleFonts.roboto(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage(student.avatarAsset),
              onBackgroundImageError: (_, __) {},
              child: Image.asset(
                student.avatarAsset,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 45),
              ),
            ),
            const SizedBox(height: 10),
            Text(student.name, style: GoogleFonts.roboto(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            Text('Clases actuales:', style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: student.courses.length,
                itemBuilder: (context, index) {
                  final course = student.courses[index];
                  // Determine approval threshold (special case for English)
                  final isEnglish = course.name.toLowerCase().contains('ingles');
                  final threshold = isEnglish ? 85.0 : 70.0;
                  final avg = course.average;
                  final status = avg >= 90
                      ? 'Sobresaliente'
                      : (avg >= threshold ? 'Aprobado' : 'Reprobado');

                  return ListTile(
                    title: Text(course.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(status, style: GoogleFonts.roboto(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text('Nota: ${avg.toStringAsFixed(1)}', style: GoogleFonts.roboto()),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () async {
                      await Navigator.push(context, MaterialPageRoute(builder: (_) => CoursePage(course: course)));
                      setState(() {});
                    },
                  );
                },
              ),
            ),
            const Divider(),
            Text('Promedio general: ${student.overallAverage.toStringAsFixed(2)}', style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Rango: ${student.overallRange}', style: GoogleFonts.roboto(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
