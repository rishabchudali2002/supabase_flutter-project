import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/student_model.dart';

class StudentService {
  final supabase = Supabase.instance.client;

  // CREATE
  Future<void> addStudent(Student student) async {
    await supabase.from('students').insert(student.toJson());
  }

  // READ
  Future<List<Student>> getStudents() async {
    final data = await supabase.from('students').select();

    return (data as List)
        .map((e) => Student.fromJson(e))
        .toList();
  }

  // UPDATE
  Future<void> updateStudent(Student student) async {
    await supabase
        .from('students')
        .update(student.toJson())
        .eq('id', student.id!);
  }

  // DELETE
  Future<void> deleteStudent(int id) async {
    await supabase
        .from('students')
        .delete()
        .eq('id', id);
  }
}