import 'dio_handler.dart';

/// Mock API that returns hardcoded JSON responses.
///
/// This simulates a real backend so the assessment works without internet.
/// Candidates should NOT modify this file.
class MockApi {
  dynamic handleRequest({
    required String endpoint,
    required RequestMethod method,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) {
    // ── Products endpoints (example feature) ──
    if (endpoint == '/products' && method == RequestMethod.get) {
      return _productsList;
    }

    // ── Books endpoints (assessment tasks) ──
    if (endpoint == '/books' && method == RequestMethod.get) {
      return _booksList;
    }

    if (endpoint == '/books/search' && method == RequestMethod.get) {
      final query = (queryParameters?['q'] as String?)?.toLowerCase() ?? '';
      if (query.isEmpty) return _booksList;
      return (_booksList as List).where((book) {
        final title = (book['title'] as String).toLowerCase();
        final author = (book['author_name'] as String).toLowerCase();
        return title.contains(query) || author.contains(query);
      }).toList();
    }

    if (endpoint == '/books' && method == RequestMethod.post) {
      // Simulate successful creation — return the posted data with an ID
      return {
        'id': 999,
        ...?data,
        'is_available': true,
        'borrow_count': 0,
      };
    }

    // Unknown endpoint
    return null;
  }

  // ── Mock Data ──

  static final List<Map<String, dynamic>> _productsList = [
    {
      'id': 1,
      'name': 'Wireless Mouse',
      'price': 29.99,
      'category': 'Electronics',
      'in_stock': true,
      'quantity': 150,
    },
    {
      'id': 2,
      'name': 'USB-C Cable',
      'price': 12.50,
      'category': 'Electronics',
      'in_stock': true,
      'quantity': 300,
    },
    {
      'id': 3,
      'name': 'Desk Lamp',
      'price': 45.00,
      'category': 'Furniture',
      'in_stock': false,
      'quantity': 0,
    },
    {
      'id': 4,
      'name': 'Notebook Pack',
      'price': 8.99,
      'category': 'Stationery',
      'in_stock': true,
      'quantity': 500,
    },
  ];

  static final List<Map<String, dynamic>> _booksList = [
    {
      'id': 1,
      'title': 'Clean Code',
      'author_name': 'Robert C. Martin',
      'published_at': '2008-08-01',
      'rating': 4.5,
      'tags': ['programming', 'best-practices'],
      'cover_image_url': null,
      'is_available': true,
      'borrow_count': 142,
    },
    {
      'id': 2,
      'title': 'The Pragmatic Programmer',
      'author_name': 'David Thomas',
      'published_at': '1999-10-20',
      'rating': 4.7,
      'tags': ['programming', 'career'],
      'cover_image_url': 'https://example.com/pragmatic.jpg',
      'is_available': true,
      'borrow_count': 98,
    },
    {
      'id': 3,
      'title': 'Design Patterns',
      'author_name': 'Erich Gamma',
      'published_at': '1994-10-31',
      'rating': 4.2,
      'tags': ['programming', 'patterns', 'oop'],
      'cover_image_url': 'https://example.com/gof.jpg',
      'is_available': false,
      'borrow_count': 210,
    },
    {
      'id': 4,
      'title': 'Flutter in Action',
      'author_name': 'Eric Windmill',
      'published_at': '2020-01-07',
      'rating': 3.8,
      'tags': ['flutter', 'mobile'],
      'cover_image_url': null,
      'is_available': true,
      'borrow_count': 55,
    },
    {
      'id': 5,
      'title': 'Refactoring',
      'author_name': 'Martin Fowler',
      'published_at': '2018-11-20',
      'rating': 4.6,
      'tags': ['programming', 'refactoring'],
      'cover_image_url': 'https://example.com/refactoring.jpg',
      'is_available': true,
      'borrow_count': 175,
    },
  ];
}
