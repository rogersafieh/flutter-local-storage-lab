# Lab: Using Local Storage with Flutter — Student Manager

A Flutter **Student Management** app built with **Provider**. You can add, edit and delete students, and the list is saved in the browser's **local storage** as JSON, so it survives a page refresh.

**Author:** Rojeh Safieh — Software Engineering, Kinneret Academic College

## Features

| Lab requirement | Where | Status |
|---|---|---|
| `Student` model with `toMap` / `fromMap` | `lib/student_model.dart` | ✅ |
| `StudentProvider` (ChangeNotifier) with add / update / delete | `lib/student_provider.dart` | ✅ |
| Add / Edit Student screen (one screen for both) | `lib/edit_student_screen.dart` | ✅ |
| Home screen with student list and **+** button | `lib/home_screen.dart` | ✅ |
| `ChangeNotifierProvider` at the root, `initLocalStorage()` in `main` | `lib/main.dart` | ✅ |
| Students saved as JSON in local storage and loaded on start | `_saveToStorage()` / `_loadStudentsFromStorage()` | ✅ |
| **Challenge 1:** swipe a student to delete it (`Dismissible`) | `lib/home_screen.dart` | ✅ |
| **Challenge 2:** no crash on a bad age (`int.tryParse` + SnackBar) | `lib/edit_student_screen.dart` | ✅ |
| **Challenge 3:** sort by name or age, choice saved under key `sortBy` | `lib/student_provider.dart`, `lib/home_screen.dart` | ✅ |

## Screenshots

Taken from the running app at `http://localhost:8080`.

| | |
|---|---|
| **1. Empty list** <br> ![](screenshots/01_empty_list.jpg) | **2. Add Student form** <br> ![](screenshots/02_add_student_form.jpg) |
| **3. List with students** <br> ![](screenshots/03_list_with_students.jpg) | **4. After a page refresh: still saved** <br> ![](screenshots/04_after_refresh_still_saved.jpg) |
| **5. Edit Student (age 25 → 26)** <br> ![](screenshots/05_edit_age_changed.jpg) | **6. List after edit** <br> ![](screenshots/06_list_after_edit.jpg) |
| **7. Sort menu** <br> ![](screenshots/07_sort_menu.jpg) | **8. Sorted by age** <br> ![](screenshots/08_sorted_by_age.jpg) |
| **9. Sort order kept after refresh** <br> ![](screenshots/09_sort_kept_after_refresh.jpg) | **10. Non-numeric age → SnackBar, no crash** <br> ![](screenshots/10_invalid_age_snackbar.jpg) |
| **11. Before swipe-to-delete** <br> ![](screenshots/11_before_swipe_delete.jpg) | **12. After swipe-to-delete** <br> ![](screenshots/12_after_swipe_delete.jpg) |

**13. What is stored in local storage** (keys `students` and `sortBy`, read from `window.localStorage`):

![](screenshots/13_local_storage_contents.jpg)

## How it works

1. `main()` calls `WidgetsFlutterBinding.ensureInitialized()` and `await initLocalStorage()` so storage is ready before the app starts.
2. The `StudentProvider` gets the `localStorage` object. In its constructor it reads the `students` key and decodes the JSON back into `Student` objects.
3. Every add, update and delete calls `_saveToStorage()`, which encodes the whole list with `jsonEncode`, then `notifyListeners()` so the `Consumer` on the home screen rebuilds.

## Before local storage (Step 7)

`docs/step7_in_memory/` keeps the earlier in-memory versions of `main.dart` and `student_provider.dart`. With those, students are lost on every refresh, which is the problem this lab fixes.

## Quality checks

Run on the final code (Flutter on Windows):

| Check | Result |
|---|---|
| `flutter analyze` | **No issues found** |
| `flutter test` | **All 2 tests passed** |
| Manual test in Chrome (add, edit, delete, refresh, sort, bad age) | All working, see screenshots |

## Run it

```bash
flutter pub get
flutter run -d chrome --web-port 8080
```

Run the unit tests (JSON round-trip of the model):

```bash
flutter test
```

## Packages

- [`provider`](https://pub.dev/packages/provider)
- [`localstorage`](https://pub.dev/packages/localstorage)

Lab content adapted from an IBM Skills Network lab (Apache 2.0).
