// ...existing code...
/// Sealed error hierarchy for API error handling.
/// Used in the BONUS task (Task 7).
///
/// This is a modern Dart 3 pattern — the `sealed` keyword ensures that
/// switch expressions on ApiError are exhaustive (the compiler checks
/// you've handled every subtype).
sealed class ApiError {
  const ApiError();
}

/// Thrown when there's no internet or the server is unreachable.
class NetworkError extends ApiError {
  final String message;
  const NetworkError(this.message);
}

/// Thrown when the server returns 404 — the resource was not found.
class NotFoundError extends ApiError {
  final int statusCode;
  const NotFoundError(this.statusCode);
}

/// Thrown when the server returns 401 — the user is not authenticated.
class UnauthorizedError extends ApiError {
  const UnauthorizedError();
}

/// Thrown for any other unexpected error.
class UnknownError extends ApiError {
  final Object? cause;
  const UnknownError([this.cause]);
}


