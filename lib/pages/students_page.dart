import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:students_project/cubit/student_cubit.dart';
import 'package:students_project/cubit/student_state.dart';
import 'package:students_project/models/student_model.dart';
import 'package:students_project/widget/student_tile.dart';

class StudentsPage extends StatelessWidget {
  const StudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudentCubit, StudentState>(
      builder: (context, state) {
        if (students.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people_outline, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'لا يوجد طلاب في هذا الفصل حالياً',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              context.read<StudentCubit>().addNewStudent();
            },
            backgroundColor: Colors.blue[800],
            child: Icon(Icons.add, color: Colors.white),
          ),
          appBar: AppBar(
            backgroundColor: Colors.white,

            title: Text("Class 10-A Students"),
            centerTitle: true,
            leading: Icon(Icons.arrow_back),
          ),
          body: ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              return StudentTile(student: student);
            },
          ),
        );
      },
    );
  }
}
