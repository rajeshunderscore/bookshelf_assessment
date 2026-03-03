// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: unused_import
import 'dart:convert';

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

class BookModel extends Equatable {
  final int id;
  final String title;
  final String authorName;
  final DateTime publishedAt;
  final double rating;
  final List<String> tags;
  final String? coverImageUrl;
  final bool isAvailable;
  final int borrowCount;
  const BookModel({
    required this.id,
    required this.title,
    required this.authorName,
    required this.publishedAt,
    required this.rating,
    required this.tags,
    this.coverImageUrl,
    required this.isAvailable,
    required this.borrowCount,
  });

  BookModel copyWith({
    int? id,
    String? title,
    String? authorName,
    DateTime? publishedAt,
    double? rating,
    List<String>? tags,
    String? coverImageUrl,
    bool? isAvailable,
    int? borrowCount,
  }) {
    return BookModel(
      id: id ?? this.id,
      title: title ?? this.title,
      authorName: authorName ?? this.authorName,
      publishedAt: publishedAt ?? this.publishedAt,
      rating: rating ?? this.rating,
      tags: tags ?? this.tags,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      borrowCount: borrowCount ?? this.borrowCount,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author_name': authorName,
    'published_at': publishedAt.toIso8601String(),
    'rating': rating,
    'tags': tags,
    'cover_image_url': coverImageUrl,
    'is_available': isAvailable,
    'borrow_count': borrowCount,
  };

  factory BookModel.fromJson(Map<String, dynamic> map) {
    return BookModel(
      id: map['id'] as int,
      title: map['title'] as String,
      authorName: map['author_name'] as String,
      publishedAt: DateTime.parse(map['published_at'] as String),
      rating: (map['rating'] as num).toDouble(),
      tags: List<String>.from(map['tags'] as List<dynamic>),
      coverImageUrl: map['cover_image_url'] as String?,
      isAvailable: map['is_available'] as bool,
      borrowCount: map['borrow_count'] as int,
    );
  }

  @override
  List<Object?> get props {
    return [
      id,
      title,
      authorName,
      publishedAt,
      rating,
      tags,
      coverImageUrl,
      isAvailable,
      borrowCount,
    ];
  }
}
