import 'mock_api.dart';

/// HTTP request methods supported by the DioHandler.
enum RequestMethod { get, post, put, delete }

/// A simplified network handler that mirrors the real project's DioHandler.
///
/// In the real codebase, this wraps Dio with interceptors, token management,
/// and multiple base URLs. For this assessment, it uses [MockApi] to return
/// hardcoded responses so no internet connection is needed.
///
/// **Candidates:** Treat this as a real API client. Call [makeRequest] with
/// the correct endpoint, method, and parameters. The return type and error
/// behavior match the real DioHandler.
class DioHandler {
  final MockApi _mockApi = MockApi();

  /// Makes an API request and returns the decoded JSON response.
  ///
  /// - [endpoint]: The API path (e.g., '/products', '/books/search')
  /// - [method]: HTTP method (defaults to GET)
  /// - [data]: Request body for POST/PUT requests
  /// - [queryParameters]: URL query parameters (e.g., {'q': 'flutter'})
  ///
  /// Returns the decoded JSON (could be a `List` or `Map`).
  /// Returns `null` if the request fails.
  /// Throws [DioHandlerException] for specific error scenarios.
  Future<dynamic> makeRequest({
    required String endpoint,
    RequestMethod method = RequestMethod.get,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    return _mockApi.handleRequest(
      endpoint: endpoint,
      method: method,
      data: data,
      queryParameters: queryParameters,
    );
  }
}

/// Exception thrown by [DioHandler] when a request fails.
///
/// This mirrors DioException from the real Dio package.
/// Contains a [type] to identify what kind of failure occurred
/// and an optional [statusCode] for HTTP errors.
class DioHandlerException implements Exception {
  final DioHandlerExceptionType type;
  final int? statusCode;
  final String message;

  const DioHandlerException({
    required this.type,
    this.statusCode,
    this.message = '',
  });

  @override
  String toString() => 'DioHandlerException($type, $statusCode, $message)';
}

/// Types of failures that can occur during a request.
enum DioHandlerExceptionType {
  connectionError,
  receiveTimeout,
  badResponse,
  unknown,
}
