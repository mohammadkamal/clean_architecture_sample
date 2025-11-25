/// Base exception class for application errors
abstract class AppException implements Exception {
  final String message;
  final dynamic originalError;
  final StackTrace? stackTrace;

  const AppException({
    required this.message,
    this.originalError,
    this.stackTrace,
  });

  @override
  String toString() => message;
}

/// Exception for network-related errors
class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.originalError,
    super.stackTrace,
  });
}

/// Exception for data not found errors
class NotFoundException extends AppException {
  const NotFoundException({
    required super.message,
    super.originalError,
    super.stackTrace,
  });
}

/// Exception for validation errors
class ValidationException extends AppException {
  const ValidationException({
    required super.message,
    super.originalError,
    super.stackTrace,
  });
}

/// Exception for server errors
class ServerException extends AppException {
  const ServerException({
    required super.message,
    super.originalError,
    super.stackTrace,
  });
}

/// Exception for unknown errors
class UnknownException extends AppException {
  const UnknownException({
    required super.message,
    super.originalError,
    super.stackTrace,
  });
}
