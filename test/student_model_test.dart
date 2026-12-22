import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:student_manager/student_model.dart';

void main() {
  test('Student survives toMap -> JSON -> fromMap', () {
    final original = Student(
      id: 42,
      firstName: 'Lina',
      lastName: 'Haddad',
      age: 22,
      major: 'Computer Science',
    );

    final json = jsonEncode(original.toMap());
    final restored =
        Student.fromMap(jsonDecode(json) as Map<String, dynamic>);

    expect(restored.id, 42);
    expect(restored.firstName, 'Lina');
    expect(restored.lastName, 'Haddad');
    expect(restored.age, 22);
    expect(restored.major, 'Computer Science');
  });

  test('A list of students round-trips the way the provider stores it', () {
    final students = [
      Student(id: 1, firstName: 'A', lastName: 'B', age: 20, major: 'X'),
      Student(id: 2, firstName: 'C', lastName: 'D', age: 21, major: 'Y'),
    ];

    final stored = jsonEncode(students.map((s) => s.toMap()).toList());
    final loaded = (jsonDecode(stored) as List)
        .map((item) => Student.fromMap(item as Map<String, dynamic>))
        .toList();

    expect(loaded.length, 2);
    expect(loaded[1].firstName, 'C');
    expect(loaded[1].age, 21);
  });
}
