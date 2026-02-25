import 'package:flutter/material.dart';
import 'add_course_page.dart';

class KrsPage extends StatefulWidget {
  const KrsPage({super.key});

  @override
  State<KrsPage> createState() => _KrsPageState();
}

class _KrsPageState extends State<KrsPage> {
  List<Map<String, dynamic>> courses = [];
  int totalCredits = 0;

  void openAddCourse() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddCoursePage(),
      ),
    );

    // FLOWCHART GATE
    if (result != null) {
      setState(() {
        courses.add(result);
        totalCredits += result["credits"] as int;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("KRS Semester")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Selected Courses",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: courses.isEmpty
                  ? const Center(child: Text("No course selected"))
                  : ListView.builder(
                      itemCount: courses.length,
                      itemBuilder: (context, index) {
                        final course = courses[index];

                        return ListTile(
                          title: Text(course["name"]),
                          subtitle: Text(
                            "${course["credits"]} SKS - ${course["semester"]}",
                          ),
                          trailing: course["mandatory"] == true
                              ? const Icon(Icons.check_circle,
                                  color: Colors.green)
                              : null,
                        );
                      },
                    ),
            ),

            const Divider(),
            Text(
              "Total Credits: $totalCredits",
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: openAddCourse,
                child: const Text("Add Course"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}