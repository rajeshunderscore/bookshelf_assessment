import 'package:equatable/equatable.dart';

/// Model representing a Book returned by the API.
///
/// API shape:
/// {
///   "id": 1,
///   "title": "Clean Code",
///   "author_name": "Robert C. Martin",
///   "published_at": "2008-08-01",
///   "rating": 4.5,
///   "tags": ["programming", "best-practices"],
///   "cover_image_url": null,
///   "is_available": true,
///   "borrow_count": 142
/// }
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
        required this.coverImageUrl,
        required this.isAvailable,
        required this.borrowCount,
    });

    
    factory BookModel.fromJson(Map<String, dynamic> json) {
        return BookModel(
            id: json['id'] as int,
            title: json['title'] as String,
            authorName: json['author_name'] as String,
            publishedAt: DateTime.parse(json['published_at'] as String),
            rating: (json['rating'] as num).toDouble(),
            tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
            coverImageUrl: json['cover_image_url'] as String?,
            isAvailable: json['is_available'] as bool,
            borrowCount: json['borrow_count'] as int,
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
    List<Object?> get props => [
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