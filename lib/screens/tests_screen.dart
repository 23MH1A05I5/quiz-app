import 'package:adv_quiz/data/local_data.dart';
import 'package:adv_quiz/screens/test_screen.dart';
import 'package:flutter/material.dart';
class TestsScreen extends StatelessWidget {
  final String subject;
  
  const TestsScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    final tests = LocalData.getTestsBySubject(subject);
    
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(subject),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Tests'),
              Tab(text: 'Overview'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tests Tab
            ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: tests.length,
              itemBuilder: (context, index) {
                final test = tests[index];
                return Card(
                  child: ListTile(
                    title: Text(test.title),
                    subtitle: Text('30 questions • 30 minutes'),
                    trailing: test.isCompleted 
                        ? const Icon(Icons.check_circle, color: Colors.green)
                        : null,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TestScreen(test: test),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
            
            // Overview Tab
            const Center(child: Text('Subject overview content')),
          ],
        ),
      ),
    );
  }
}