import 'package:domain/domain.dart';
import 'package:datasource/datasource.dart';
import '../errors/app_exception.dart';
import '../errors/error_handler.dart';

/// Service for managing events
class EventService {
  final EventDatasource _datasource;

  EventService(this._datasource);

  /// Get all events
  Future<List<Event>> getEvents() async {
    try {
      return await _datasource.getEvents();
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Get event by ID
  Future<Event> getEventById(String id) async {
    try {
      if (id.isEmpty) {
        throw const ValidationException(message: 'Event ID cannot be empty');
      }
      return await _datasource.getEventById(id);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Create a new event
  Future<Event> createEvent(Event event) async {
    try {
      _validateEvent(event);
      return await _datasource.createEvent(event);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Update an existing event
  Future<Event> updateEvent(Event event) async {
    try {
      _validateEvent(event);
      return await _datasource.updateEvent(event);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  /// Delete an event
  Future<void> deleteEvent(String id) async {
    try {
      if (id.isEmpty) {
        throw const ValidationException(message: 'Event ID cannot be empty');
      }
      return await _datasource.deleteEvent(id);
    } catch (e, stackTrace) {
      throw _handleError(e, stackTrace);
    }
  }

  void _validateEvent(Event event) {
    if (event.title.isEmpty) {
      throw const ValidationException(message: 'Event title cannot be empty');
    }
    if (event.description.isEmpty) {
      throw const ValidationException(
          message: 'Event description cannot be empty');
    }
    if (event.location.isEmpty) {
      throw const ValidationException(message: 'Event location cannot be empty');
    }
    if (event.maxAttendees <= 0) {
      throw const ValidationException(
          message: 'Max attendees must be greater than 0');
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
