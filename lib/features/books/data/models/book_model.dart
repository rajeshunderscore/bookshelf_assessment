// ignore_for_file: unused_import
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';


class BookModel extends Equatable{
  final int id;
  final String title;
  final String authorName;
  final DateTime publishedAt;
  final double rating;
  final List<String> tags;
  final String? coverImageUrl ;
  final bool isAvailable;
  final int borrowCount;

  const BookModel({
    required this.id,
    required this.title,
    required this.authorName,
    required this.borrowCount,
    required this.rating,
    required this.isAvailable,
    required this.publishedAt,
    this.coverImageUrl,
    required this.tags,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] as int,
      title: json['title'] as String,
      rating: (json['rating'] as num).toDouble(),
      authorName: json['author_name'] as String,
      isAvailable: json['is_available'] as bool,
      borrowCount: json['borrow_count'] as int,
      publishedAt: DateTime.parse(json['published_at'] as String),
      coverImageUrl: json['cover_image_url'] as String?,
      tags: json['tags'] as List<String>,
    );
  }
  Map<String,dynamic> toJson() => {
        'id': id,
        'title': title,
        'rating': rating,
        'author_name': authorName,
        'is_available': isAvailable,
        'borrow_count': borrowCount,
        'published_at': publishedAt,
        'cover_image_url': coverImageUrl,
        'tags': tags,
  };
BookModel copyWith({
  int? id,
  String? title,
  String? authorName,
  DateTime? publishedAt,
  double? rating,
  List<String>? tags,
  String? coverImageUrl ,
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
}