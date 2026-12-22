// file: lib/student_provider.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'student_model.dart';

class StudentProvider with ChangeNotifier {
  final LocalStorage storage;
  List<Student> _students = [];
  String _sortBy = 'name';

  StudentProvider({required this.storage}) {
    _sortBy = storage.getItem('sortBy') ?? 'name';
    _loadStudentsFromStorage();
  }

  String get sortBy => _sortBy;

  List<Student> get students {
    final sorted = List<Student>.from(_students);
    if (_sortBy == 'age') {
      sorted.sort((a, b) => a.age.compareTo(b.age));
    } else {
      sorted.sort((a, b) => '${a.firstName} ${a.lastName}'
          .toLowerCase()
          .compareTo('${b.firstName} ${b.lastName}'.toLowerCase()));
    }
    return sorted;
  }

  void setSortBy(String value) {
    _sortBy = value;
    storage.setItem('sortBy', value);
    notifyListeners();
  }

  void _loadStudentsFromStorage() async {
    var data = storage.getItem('students');
    if (data != null) {
      _students = List<Student>.from((jsonDecode(data) as List)
          .map((item) => Student.fromMap(item as Map<String, dynamic>)));
      notifyListeners();
    }
  }

  void _saveToStorage() {
    storage.setItem('students',
        jsonEncode(_students.map((student) => student.toMap()).toList()));
  }

  void addStudent(Student student) {
    _students.add(student);
    _saveToStorage();
    notifyListeners();
  }

  void deleteStudent(int id) {
    _students.removeWhere((element) => element.id == id);
    _saveToStorage();
    notifyListeners();
  }

  void updateStudent(Student student) {
    var index = _students.indexWhere((element) => element.id == student.id);
    if (index != -1) {
      _students[index] = student;
      _saveToStorage();
      notifyListeners();
    }
  }
}
