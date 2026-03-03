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
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _ratingController = TextEditingController();

  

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
      appBar: AppBar(title: const Text("Add Book")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Title is required";
                  }
                  if (value.trim().length < 3) {
                    return "Title must be at least 3 characters";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),
            TextFormField(
              controller: _authorController,
              decoration: const InputDecoration(
                labelText: "Author",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if(value==null || value.trim().isEmpty){
                  return "Author is required";
                }
              },
            ),
              const SizedBox(height: 16),

          TextFormField(
            controller: _ratingController,
            decoration: const InputDecoration(
              labelText: "Rating",
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if(value==null || value.trim().isEmpty){
                return "rating is required";
              }
              final double? rating = double.tryParse(value);
               if (rating== null) {
                  return 'Invalid rating: not a valid number';
               }
               if(rating<1.0 || rating>5.0){
                return "Rating must be between 1.0 and 5.0";
               }
            return null;
            },
          ) , 
           const SizedBox(height: 24),

            
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Book added successfully!"),
                      ),
                    );
                  }
                },
                child: const Text("Add Book"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
          