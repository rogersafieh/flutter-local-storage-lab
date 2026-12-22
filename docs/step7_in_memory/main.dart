// Step 6 version (before local storage). Kept for reference only.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';
import 'student_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<StudentProvider>(
      create: (_) => StudentProvider(),
      child: MaterialApp(
        title: 'Student Management App',
        home: HomeScreen(),
      ),
    );
  }
}
