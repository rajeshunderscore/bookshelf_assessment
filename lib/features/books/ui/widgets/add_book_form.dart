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
    final _formKey = GlobalKey<FormState>();

  // TODO: Declare TextEditingControllers
  late final TextEditingController _titleController;
  late final TextEditingController _authorController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _authorController = TextEditingController();
  }

  // TODO: Implement dispose()
  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  // TODO: Implement form UI

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: <Widget>[
          TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
          TextFormField(
                controller: _authorController,
                decoration: const InputDecoration(labelText: 'Author'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an author';
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Adding Book...')),
                    );
                  }
                },
                child: const Text('Submit'),
              ),
        ],
      ),
    );
  }
}
