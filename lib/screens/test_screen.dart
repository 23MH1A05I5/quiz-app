import 'dart:async';

import 'package:adv_quiz/models/user_model.dart';
import 'package:flutter/material.dart';
class TestScreen extends StatefulWidget {
  final Test test;
  
  const TestScreen({super.key, required this.test});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  late Timer _timer;
  late int _timeLeft;
  int _currentIndex = 0;
  int _score = 0;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _timeLeft = 30 * 60; // 30 minutes in seconds
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() => _timeLeft--);
      } else {
        _completeTest(false);
      }
    });
  }

  void _answerQuestion(int selectedIndex) {
    if (widget.test.questions[_currentIndex].correctAnswer == selectedIndex) {
      _score++;
    }

    if (_currentIndex < widget.test.questions.length - 1) {
      setState(() => _currentIndex++);
    } else {
      _completeTest(true);
    }
  }

  void _completeTest(bool didFinish) {
    _timer.cancel();
    final passed = (_score / widget.test.questions.length) >= 0.8;
    
    if (passed) {
      widget.test.isCompleted = true;
    }

    setState(() => _isCompleted = true);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(didFinish ? 'Test Completed!' : 'Time Expired!'),
        content: Text('Score: $_score/${widget.test.questions.length}\n'
            '${passed ? 'You passed!' : 'Try again'}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isCompleted) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.test.title)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Test Completed!', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 20),
              Text('Score: $_score/${widget.test.questions.length}'),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Tests'),
              ),
            ],
          ),
        ),
      );
    }

    final question = widget.test.questions[_currentIndex];
    final minutes = _timeLeft ~/ 60;
    final seconds = _timeLeft % 60;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.test.title),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / widget.test.questions.length,
            ),
            const SizedBox(height: 20),
            Text(
              'Question ${_currentIndex + 1}/${widget.test.questions.length}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 20),
            Text(
              question.text,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 30),
            ...question.options.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _answerQuestion(index),
                    child: Text(option),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}