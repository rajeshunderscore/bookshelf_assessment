// ignore_for_file: unused_import
import 'package:equatable/equatable.dart';

// ╔══════════════════════════════════════════════════════════════════════╗
// ║  TASK 1: JSON Model Implementation (15 marks)                       ║
// ║                                                                      ║
// ║  Implement the BookModel class below.                                ║
// ║                                                                      ║
// ║  REFERENCE: See ProductModel in                                      ║
// ║    lib/features/products/data/models/product_model.dart              ║
// ╚══════════════════════════════════════════════════════════════════════╝
//
// The API returns this JSON shape:
// {
//   "id": 1,
//   "title": "Clean Code",
//   "author_name": "Robert C. Martin",
//   "published_at": "2008-08-01",
//   "rating": 4.5,
//   "tags": ["programming", "best-practices"],
//   "cover_image_url": null,
//   "is_available": true,
//   "borrow_count": 142
// }
//
// Requirements:
// 1. Declare all fields with correct Dart types
//    - Note: "cover_image_url" can be null
//    - Note: "published_at" is a date string → store as DateTime
//    - Note: "rating" can come as int OR double from JSON (e.g., 4 or 4.5)
//    - Note: "tags" is a list of strings
//
// 2. Implement factory BookModel.fromJson(Map<String, dynamic> json)
//
// 3. Implement Map<String, dynamic> toJson()
//
// 4. Extend Equatable and override props
//
// 5. Implement copyWith method
//
// ─── YOUR CODE BELOW ───

// TODO: Implement BookModel class
