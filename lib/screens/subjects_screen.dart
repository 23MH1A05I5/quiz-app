import 'package:adv_quiz/screens/tests_screen.dart';
import 'package:flutter/material.dart';
class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  final List<String> subjects = const [
    'Mathematics',
    'Science',
    'History',
    'Geography',
    'English',
    'Computer Science',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Subject')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [const Color.fromARGB(255, 190, 21, 151),const Color.fromARGB(255, 9, 125, 182)])
        ),
        child: GridView.count(
          crossAxisCount: 2,
          padding: const EdgeInsets.all(16.0),
          children: subjects.map((subject) => _buildSubjectCard(context, subject)).toList(),
        ),
      ),
    );
  }

  Widget _buildSubjectCard(BuildContext context, String subject) {
    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TestsScreen(subject: subject),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.book, size: 40),
            const SizedBox(height: 10),
            Text(subject, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}