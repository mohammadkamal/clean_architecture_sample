import 'package:domain/domain.dart';
import 'package:datasource/datasource.dart';
import '../errors/app_exception.dart';
import '../errors/error_handler.dart';

/// Service for managing attendees
class AttendeeService {
  final AttendeeDatasource _datasource;

  AttendeeService(this._datasource);

  /// Get all attendees
  Future<List<Attendee>> getAttendees() async {
    try {
      return await _datasource.getAttendees();
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Get attendee by ID
  Future<Attendee> getAttendeeById(String id) async {
    try {
      if (id.isEmpty) {
        throw const ValidationException(message: 'Attendee ID cannot be empty');
      }
      return await _datasource.getAttendeeById(id);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Create a new attendee
  Future<Attendee> createAttendee(Attendee attendee) async {
    try {
      _validateAttendee(attendee);
      return await _datasource.createAttendee(attendee);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Update an existing attendee
  Future<Attendee> updateAttendee(Attendee attendee) async {
    try {
      _validateAttendee(attendee);
      return await _datasource.updateAttendee(attendee);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Delete an attendee
  Future<void> deleteAttendee(String id) async {
    try {
      if (id.isEmpty) {
        throw const ValidationException(message: 'Attendee ID cannot be empty');
      }
      return await _datasource.deleteAttendee(id);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Get attendees by event ID
  Future<List<Attendee>> getAttendeesByEventId(String eventId) async {
    try {
      if (eventId.isEmpty) {
        throw const ValidationException(message: 'Event ID cannot be empty');
      }
      return await _datasource.getAttendeesByEventId(eventId);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  void _validateAttendee(Attendee attendee) {
    if (attendee.name.isEmpty) {
      throw const ValidationException(message: 'Attendee name cannot be empty');
    }
    if (attendee.email.isEmpty) {
      throw const ValidationException(
          message: 'Attendee email cannot be empty');
    }
    // Basic email validation
    if (!attendee.email.contains('@')) {
      throw const ValidationException(message: 'Invalid email format');
    }
  }

  AppException _handleError(dynamic error, StackTrace? stackTrace) {
    if (error is AppException) {
      return error;
    } else if (error is Exception) {
      final message = error.toString();
      if (message.contains('not found')) {
        return NotFoundException(
          message: message,
          originalError: error,
          stackTrace: stackTrace,
        );
      } else if (message.contains('network') ||
          message.contains('connection') ||
          message.contains('timeout')) {
        return NetworkException(
          message: message,
          originalError: error,
          stackTrace: stackTrace,
        );
      } else {
        return UnknownException(
          message: message,
          originalError: error,
          stackTrace: stackTrace,
        );
      }
    } else {
      return UnknownException(
        message: ErrorHandler.getErrorMessage(error),
        originalError: error,
        stackTrace: stackTrace,
      );
    }
  }
}
