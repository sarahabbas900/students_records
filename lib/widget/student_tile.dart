// student/presentation/student_tile.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:students_project/cubit/student_cubit.dart';
import 'package:students_project/cubit/student_state.dart';
import 'package:students_project/models/student_model.dart';

class StudentTile extends StatelessWidget {
  final StudentModel student;
  const StudentTile({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(student.id.toString()),
      resizeDuration: null,

      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      onDismissed: (direction) {
        context.read<StudentCubit>().deleteStudent(student.id);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${student.name} is deleted'),
            duration: const Duration(seconds: 1),
          ),
        );
      },

      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue.shade100,
            child: Text(
              student.name.isNotEmpty ? student.name[0] : '?',
              style: const TextStyle(color: Colors.blue),
            ),
          ),
          title: Text(student.name),
          subtitle: Text(student.id.toString()),
          trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        ),
      ),
    );
  }
}
