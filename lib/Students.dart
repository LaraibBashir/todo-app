import 'package:flutter/material.dart';

import 'add_students.dart';
import 'edit_students.dart';
import 'components/custom_button.dart';

class Student {
  String name;
  String rollNo;
  String? dob;

  Student({required this.name, required this.rollNo, this.dob});
}

class Students extends StatefulWidget {
  const Students({super.key});

  @override
  State<Students> createState() {
    return _StudentsState();
  }
}

class _StudentsState extends State<Students> {
  List<Student> students = [
    Student(name: "Laraib Bashir", rollNo: "101", dob: "23 May 2004"),
    Student(name: "Aiman", rollNo: "102", dob: "15 June 2005"),
    Student(name: "Sara Khan", rollNo: "103", dob: "10 August 2004"),
    Student(name: "Ayesha Malik", rollNo: "105", dob: "18 December 2004"),
  ];

  void addStudent() async {
    final Student? newStudent = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddStudents()),
    );

    if (newStudent != null) {
      setState(() {
        students.add(newStudent);
      });
    }
  }

  void editStudent(int index) async {
    final Student? updatedStudent = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            EditStudents(student: students[index], index: index),
      ),
    );

    if (updatedStudent != null) {
      setState(() {
        students[index] = updatedStudent;
      });
    }
  }

  void deleteStudent(int index) {
    setState(() {
      students.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Students")),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: students.length,

        itemBuilder: (context, index) {
          Student student = students[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),

            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        student.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          Text("Roll No: ${student.rollNo}"),
                          const SizedBox(width: 20),
                          Text("DOB: ${student.dob ?? "Not Available"}"),
                        ],
                      ),
                    ],
                  ),
                ),

                CustomButton(
                  label: "",
                  onButtonTap: () {
                    editStudent(index);
                  },
                  buttonIcon: Icons.edit,
                ),

                const SizedBox(width: 8),

                CustomButton(
                  label: "",
                  onButtonTap: () {
                    deleteStudent(index);
                  },
                  buttonIcon: Icons.delete,
                  isDelete: true,
                ),
              ],
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addStudent,
        child: const Icon(Icons.add),
      ),
    );
  }
}
