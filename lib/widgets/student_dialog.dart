import 'package:flutter/material.dart';
import '../models/student_model.dart';

class StudentDialog extends StatefulWidget {
  final Function(Student) onSave;
  final Student? student;

  const StudentDialog({
    super.key,
    required this.onSave,
    this.student,
  });

  @override
  State<StudentDialog> createState() => _StudentDialogState();
}

class _StudentDialogState extends State<StudentDialog> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final courseController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.student != null) {
      nameController.text = widget.student!.name;
      ageController.text = widget.student!.age.toString();
      courseController.text = widget.student!.course;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.student == null
            ? 'Add Student'
            : 'Update Student',
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
              ),
            ),
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Age',
              ),
            ),
            TextField(
              controller: courseController,
              decoration: const InputDecoration(
                labelText: 'Course',
              ),
            ),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            final student = Student(
              id: widget.student?.id,
              name: nameController.text,
              age: int.parse(ageController.text),
              course: courseController.text,
            );

            widget.onSave(student);
            Navigator.pop(context);
          },
          child: const Text('Save'),
        )
      ],
    );
  }
}