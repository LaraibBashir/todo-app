import 'package:flutter/material.dart';
import 'Students.dart';
import 'components/custom_text_field.dart';
import 'components/custom_button.dart';

class EditStudents extends StatefulWidget {
  final Student student;
  final int index;

  const EditStudents({
    super.key,
    required this.student,
    required this.index,
  });

  @override
  State<EditStudents> createState() {
    return _EditStudentsState();
  }
}

class _EditStudentsState extends State<EditStudents> {
  late TextEditingController nameController;
  late TextEditingController rollNoController;
  late TextEditingController dobController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.student.name,
    );

    rollNoController = TextEditingController(
      text: widget.student.rollNo,
    );

    dobController = TextEditingController(
      text: widget.student.dob,
    );
  }

  void updateStudent() {
    String name = nameController.text;
    String rollNo = rollNoController.text;
    String dob = dobController.text;

    if (name.isEmpty || rollNo.isEmpty || dob.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    Student updatedStudent = Student(
      name: name,
      rollNo: rollNo,
      dob: dob,
    );

    Navigator.pop(context, updatedStudent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Student"),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 30,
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
              label: "Update",
              onButtonTap: () {
                updateStudent();
              },
              buttonIcon: Icons.edit,
            ),
          ],
        ),
      ),
    );
  }
}