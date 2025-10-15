import 'package:flutter/material.dart';
import '../models/course.dart';
import 'package:google_fonts/google_fonts.dart';

class CoursePage extends StatefulWidget {
  final Course course;
  const CoursePage({super.key, required this.course});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController gradeController = TextEditingController();

  @override
  void dispose() {
    gradeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.course.name),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Notas por Parcial', style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: widget.course.grades.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.grade),
                    title: Text('Parcial ${index + 1}: ${widget.course.grades[index].toStringAsFixed(1)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () async {
                        if (!mounted) return;
                        // ignore: use_build_context_synchronously
                        final confirmed = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Confirmar eliminación'),
                            content: const Text('¿Estás seguro que deseas eliminar esta nota?'),
                            actions: [
                              TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('No')),
                              TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Sí')),
                            ],
                          ),
                        );

                        if (!mounted) return;
                        if (confirmed == true) {
                          setState(() {
                            widget.course.grades.removeAt(index);
                          });
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nota eliminada')));
                        }
                      },
                    ),
                  );
                },
              ),
            ),
            Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: gradeController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Agregar nota', border: OutlineInputBorder()),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Ingrese una nota';
                        final v = double.tryParse(value);
                        if (v == null || v < 0 || v > 100) return 'Debe ser entre 0 y 100';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Disable add when already 3 grades
                  ElevatedButton(
                    onPressed: widget.course.grades.length >= 3
                        ? null
                        : () {
                            if (_formKey.currentState!.validate()) {
                              setState(() {
                                widget.course.grades.add(double.parse(gradeController.text));
                                gradeController.clear();
                              });
                            }
                          },
                    child: const Text('Añadir'),
                  )
                ],
              ),
            ),
            if (widget.course.grades.length >= 3)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text('Máximo de 3 notas alcanzado', style: GoogleFonts.roboto(color: Colors.redAccent)),
              ),
            const SizedBox(height: 16),
            Text('Promedio final: ${widget.course.average.toStringAsFixed(2)}', style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Rango: ${widget.course.range}', style: GoogleFonts.roboto(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
