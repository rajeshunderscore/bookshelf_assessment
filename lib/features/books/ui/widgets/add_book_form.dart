// ignore_for_file: unused_import
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/books_cubit.dart';

// ╔══════════════════════════════════════════════════════════════════════╗
// ║  TASK 5: Form with Validation (15 marks)                            ║
// ║                                                                      ║
// ║  Build the AddBookForm widget below.                                 ║
// ║                                                                      ║
// ║  No direct reference in the Products feature — use your knowledge    ║
// ║  of Flutter forms. The pattern is standard across all Flutter apps.  ║
// ╚══════════════════════════════════════════════════════════════════════╝
//
// Requirements:
// 1. Create a StatefulWidget with:
//    - A GlobalKey<FormState> for the form
//    - TextEditingControllers for: title, author, rating
//
// 2. Dispose ALL controllers in dispose() + call super.dispose()
//
// 3. Build a Form with three TextFormFields:
//    a) Title field:
//       - Required (cannot be empty)
//       - Minimum 3 characters
//       - Error messages: 'Title is required', 'Title must be at least 3 characters'
//
//    b) Author field:
//       - Required (cannot be empty)
//       - Error message: 'Author is required'
//
//    c) Rating field:
//       - Required, must be a valid number
//       - Must be between 1.0 and 5.0 (inclusive)
//       - Use number keyboard (TextInputType.number)
//       - Error messages: 'Rating is required', 'Enter a valid number',
//         'Rating must be between 1.0 and 5.0'
//
// 4. Add an ElevatedButton labeled 'Add Book'
//    - On press: validate the form using _formKey.currentState!.validate()
//    - If valid: show a SnackBar with 'Book added successfully!'
//      (In a real app, this would call the Cubit — but for this task,
//       just show the SnackBar)
//
// ─── YOUR CODE BELOW ───

class AddBookForm extends StatefulWidget {
  const AddBookForm({super.key});

  @override
  State<AddBookForm> createState() => _AddBookFormState();
}

class _AddBookFormState extends State<AddBookForm> {
  // TODO: Declare GlobalKey<FormState>
  // TODO: Declare TextEditingControllers

  // TODO: Implement dispose()

  @override
  Widget build(BuildContext context) {
    // TODO: Implement form UI
    return const Scaffold(
      body: Center(
        child: Text('Task 5: Implement AddBookForm'),
      ),
    );
  }
}
