import 'package:flutter/material.dart';

class AddCoursePage extends StatefulWidget {
  const AddCoursePage({super.key});

  @override
  State<AddCoursePage> createState() => _AddCoursePageState();
}

class _AddCoursePageState extends State<AddCoursePage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final creditController = TextEditingController();

  String selectedSemester = "Semester 1";
  bool isMandatory = false;

  void onSubmit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, {
        "name": nameController.text.trim(),
        "credits": int.parse(creditController.text),
        "semester": selectedSemester,
        "mandatory": isMandatory,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Course")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Course Name"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter course name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: creditController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Credits"),
                validator: (value) {
                  final credit = int.tryParse(value ?? "");
                  if (credit == null || credit <= 0) {
                    return "Enter valid credits (>0)";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                value: selectedSemester,
                decoration: const InputDecoration(labelText: "Semester"),
                items: List.generate(
                  8,
                  (index) => DropdownMenuItem(
                    value: "Semester ${index + 1}",
                    child: Text("Semester ${index + 1}"),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    selectedSemester = value!;
                  });
                },
              ),

              const SizedBox(height: 12),

              CheckboxListTile(
                title: const Text("Mandatory Course"),
                value: isMandatory,
                onChanged: (value) {
                  setState(() {
                    isMandatory = value ?? false;
                  });
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onSubmit,
                  child: const Text("Submit"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}