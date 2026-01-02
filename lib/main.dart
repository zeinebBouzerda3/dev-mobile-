import 'package:flutter/material.dart';
import 'home/main_home.dart';

void main() {
  runApp(const ExamZeinebApp());
}

class ExamZeinebApp extends StatelessWidget {
  const ExamZeinebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio Zeineb',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          primary: Colors.deepPurple,
        ),

        fontFamily: 'AbrilFatface-Regular',
      ),
      home: const MainPage(),
    );
  }
}