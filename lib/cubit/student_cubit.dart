import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:students_project/cubit/student_state.dart';
import 'package:students_project/models/student_model.dart';

class StudentCubit extends Cubit<StudentState> {
  StudentCubit() : super(StudentState());
  List<StudentModel> students = [];
  void addNewStudent() {
    students.add(
      StudentModel(
        id: 5,
        img: "assets/images/profile.jpg",
        name: "New Student",
      ),
    );
    emit(StudentAdding());
  }

  void deleteStudent(int id) {
    students.where((s) => s.id != id).toList();
    emit(StudentDeleting());
  }
}
