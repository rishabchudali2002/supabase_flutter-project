import 'package:flutter/material.dart';

import '../models/student_model.dart';
import '../services/student_service.dart';
import '../widgets/student_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StudentService studentService = StudentService();

  List<Student> students = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchStudents();
  }

  Future<void> fetchStudents() async {
    setState(() {
      isLoading = true;
    });

    students = await studentService.getStudents();

    setState(() {
      isLoading = false;
    });
  }

  Future<void> addStudent(Student student) async {
    await studentService.addStudent(student);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Student Added Successfully"),
      ),
    );

    fetchStudents();
  }

  Future<void> updateStudent(Student student) async {
    await studentService.updateStudent(student);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Student Updated Successfully"),
      ),
    );

    fetchStudents();
  }

  Future<void> deleteStudent(int id) async {
    await studentService.deleteStudent(id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Student Deleted Successfully"),
      ),
    );

    fetchStudents();
  }

  void openAddDialog() {
    showDialog(
      context: context,
      builder: (_) => StudentDialog(
        onSave: addStudent,
      ),
    );
  }

  void openEditDialog(Student student) {
    showDialog(
      context: context,
      builder: (_) => StudentDialog(
        student: student,
        onSave: updateStudent,
      ),
    );
  }

  Widget buildStudentCard(Student student) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                child: Text(
                  student.name[0].toUpperCase(),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "Age: ${student.age}",
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),

                    Text(
                      "Course: ${student.course}",
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                children: [
                  IconButton(
                    onPressed: () {
                      openEditDialog(student);
                    },
                    icon: const Icon(
                      Icons.edit,
                      color: Colors.blue,
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      deleteStudent(student.id!);
                    },
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildEmptyUI() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.school,
            size: 100,
            color: Colors.grey,
          ),

          SizedBox(height: 20),

          Text(
            "No Students Found",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 10),

          Text(
            "Click + button to add students",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Supabase CRUD App",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : students.isEmpty
          ? buildEmptyUI()
          : RefreshIndicator(
        onRefresh: fetchStudents,
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            return buildStudentCard(
              students[index],
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,
        onPressed: openAddDialog,
        icon: const Icon(Icons.add),
        label: const Text("Add Student"),
      ),
    );
  }
}