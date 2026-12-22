// file: lib/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'student_provider.dart';
import 'edit_student_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student List'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
            initialValue: context.watch<StudentProvider>().sortBy,
            onSelected: (value) =>
                context.read<StudentProvider>().setSortBy(value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'name', child: Text('Sort by name')),
              PopupMenuItem(value: 'age', child: Text('Sort by age')),
            ],
          ),
        ],
      ),
      body: Consumer<StudentProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.students.length,
            itemBuilder: (context, index) {
              final student = provider.students[index];
              return Dismissible(
                key: ValueKey(student.id),
                onDismissed: (_) => provider.deleteStudent(student.id!),
                background: Container(color: Colors.red),
                child: ListTile(
                  title: Text('${student.firstName} ${student.lastName}'),
                  subtitle: Text('Age: ${student.age} - Major: ${student.major}'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditStudentScreen(student: student),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditStudentScreen(),
            ),
          );
        },
        tooltip: 'Add Student',
        child: Icon(Icons.add),
      ),
    );
  }
}
