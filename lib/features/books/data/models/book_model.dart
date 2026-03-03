import 'package:equatable/equatable.dart';
// ignore_for_file: unused_import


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


  /// Deserialize from JSON map.
  /// Note: `rating` comes as `num` -> takes both int and double from JSON, so we use `.toDouble()`.
  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] as int,
      title: json['title'] as String,
      authorName: json['author_name'] as String,
      publishedAt: DateTime.parse(json['published_at'] as String),
      rating: (json['rating'] as num).toDouble(),
      tags: List<String>.from(json['tags'] as List),
      coverImageUrl: json['cover_image_url'] as String?,
      isAvailable: json['is_available'] as bool,
      borrowCount: json['borrow_count'] as int,
    );
  }

  /// Serialize to JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author_name': authorName,
      'published_at': publishedAt.toIso8601String().split('T')[0], 
      'rating': rating,
      'tags': tags,
      'cover_image_url': coverImageUrl,
      'is_available': isAvailable,
      'borrow_count': borrowCount,
    };
  }

  /// Creates a copy with optional field overrides.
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

  @override
  List<Object?> get props => [id, title, authorName, publishedAt, rating, tags, coverImageUrl, isAvailable, borrowCount];

  void toStringAsFixed(int i) {}
}
