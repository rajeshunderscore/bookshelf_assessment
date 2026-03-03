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
  @override
  void initState() {
    _titleController = TextEditingController();
    _authorController = TextEditingController();
    _ratingController = TextEditingController();
    super.initState();
  }

  // TODO: Declare GlobalKey<FormState>
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _authorController;
  late final TextEditingController _ratingController;

  // TODO: Implement dispose()
  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: Implement form UI
    return Scaffold(
      appBar: AppBar(title: Text('Add Book Form')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Title is required';
                  } else if (value.length <= 3) {
                    return 'Title must be at least 3 characters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _authorController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Author is required";
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                controller: _ratingController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Rating is required";
                  } else if (double.tryParse((value))! > 5.0 &&
                      double.tryParse((value))! < 1.0) {
                    return "Rating must be between 1.0 and 5.0";
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Book added successfully!')),
                    );
                  }
                },
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
