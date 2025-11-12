import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  final List<Exam> exams = [
    Exam(subjectName: 'Математика 1', dateTime: DateTime(2026, 1, 15, 9, 0), rooms: ['A1']),
    Exam(subjectName: 'Програмирање', dateTime: DateTime(2026, 1, 20, 10, 0), rooms: ['B2']),
    Exam(subjectName: 'Алгоритми', dateTime: DateTime(2026, 1, 22, 8, 30), rooms: ['C3']),
    Exam(subjectName: 'Бази на податоци', dateTime: DateTime(2026, 1, 25, 12, 0), rooms: ['A2', 'A3']),
    Exam(subjectName: 'Оперативни системи', dateTime: DateTime(2026, 1, 27, 11, 0), rooms: ['D1']),
    Exam(subjectName: 'Компјутерски мрежи', dateTime: DateTime(2026, 2, 2, 9, 30), rooms: ['E1']),
    Exam(subjectName: 'Вештачка интелигенција', dateTime: DateTime(2025, 2, 10, 10, 0), rooms: ['A3']),
    Exam(subjectName: 'Мобилни апликации', dateTime: DateTime(2025, 2, 14, 13, 0), rooms: ['Lab 2']),
    Exam(subjectName: 'Менаџмент', dateTime: DateTime(2025, 2, 18, 9, 0), rooms: ['B1']),
    Exam(subjectName: 'Софтверско инженерство', dateTime: DateTime(2025, 2, 22, 10, 30), rooms: ['C2', 'C3']),
  ];

  ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 213086'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (context, index) {
                return ExamCard(exam: exams[index]);
              },
            ),
          ),
          Container(
            color: Colors.indigo[100],
            padding: const EdgeInsets.all(12),
            child: Text(
              'Вкупно испити: ${exams.length}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
