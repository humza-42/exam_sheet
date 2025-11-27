import 'package:exam_sheet/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ExamDatesheetApp());
}

class ExamDatesheetApp extends StatelessWidget {
  const ExamDatesheetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
