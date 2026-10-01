import 'package:flutter/material.dart';
import 'package:todo_app/components/custom_button.dart';
import 'Students.dart';
import 'components/custom_text_field.dart';

class AddStudents extends StatefulWidget {
  const AddStudents({super.key});

  @override
  State<AddStudents> createState() => _AddStudentsState();
}

class _AddStudentsState extends State<AddStudents> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController rollNoController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  void saveStudent() {
    String name = nameController.text;
    String rollNo = rollNoController.text;
    String dob = dobController.text;

    if (name.isEmpty || rollNo.isEmpty || dob.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Please fill all fields"),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );

      return;
    }

    final newStudent = Student(
      name: name,
      rollNo: rollNo,
      dob: dob,
    );

    Navigator.pop(context, newStudent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Student'),
      ),

      body: Container(
        padding: const EdgeInsets.all(20),

        child: Column(
          spacing: 50,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            CustomTextField(
              componentController: nameController,
              hintText: "Enter name",
            ),

            CustomTextField(
              componentController: rollNoController,
              hintText: "Enter roll no",
            ),

            CustomTextField(
              componentController: dobController,
              hintText: "Enter DOB",
            ),

            CustomButton(
              label: "Add",
              onButtonTap: () {
                saveStudent();
              },
              buttonIcon: Icons.add,
            ),
          ],
        ),
      ),
    );
  }
}