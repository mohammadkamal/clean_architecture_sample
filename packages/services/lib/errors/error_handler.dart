import 'app_exception.dart';

/// Error handler for converting exceptions to user-friendly messages
class ErrorHandler {
  /// Converts an exception to a user-friendly error message
  static String getErrorMessage(dynamic error) {
    if (error is AppException) {
      return error.message;
    } else if (error is Exception) {
      return error.toString();
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }

  /// Handles an error and returns a formatted message
  static String handleError(dynamic error, [StackTrace? stackTrace]) {
    // Log error here if needed
    if (error is NetworkException) {
      return 'Network error: ${error.message}';
    } else if (error is NotFoundException) {
      return 'Not found: ${error.message}';
    } else if (error is ValidationException) {
      return 'Validation error: ${error.message}';
    } else if (error is ServerException) {
      return 'Server error: ${error.message}';
    } else if (error is UnknownException) {
      return 'Unknown error: ${error.message}';
    } else {
      return getErrorMessage(error);
    }
  }

  /// Checks if an error is a network-related error
  static bool isNetworkError(dynamic error) {
    return error is NetworkException;
  }

  /// Checks if an error is a not found error
  static bool isNotFoundError(dynamic error) {
    return error is NotFoundException;
  }
}
