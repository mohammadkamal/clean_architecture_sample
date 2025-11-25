import 'package:domain/domain.dart';

/// Abstract interface for attendee data source
abstract class AttendeeDatasource {
  Future<List<Attendee>> getAttendees();
  Future<Attendee> getAttendeeById(String id);
  Future<Attendee> createAttendee(Attendee attendee);
  Future<Attendee> updateAttendee(Attendee attendee);
  Future<void> deleteAttendee(String id);
  Future<List<Attendee>> getAttendeesByEventId(String eventId);
}

/// In-memory implementation of attendee datasource
class AttendeeDatasourceImpl implements AttendeeDatasource {
  final List<Attendee> _attendees = [];

  AttendeeDatasourceImpl() {
    // Initialize with some sample data
    _attendees.addAll([
      Attendee(
        id: '1',
        name: 'John Doe',
        email: 'john.doe@example.com',
        phoneNumber: '+1234567890',
        registrationDate: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Attendee(
        id: '2',
        name: 'Jane Smith',
        email: 'jane.smith@example.com',
        phoneNumber: '+1987654321',
        registrationDate: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Attendee(
        id: '3',
        name: 'Bob Johnson',
        email: 'bob.johnson@example.com',
        registrationDate: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ]);
  }

  @override
  Future<List<Attendee>> getAttendees() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return List.unmodifiable(_attendees);
  }

  @override
  Future<Attendee> getAttendeeById(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _attendees.firstWhere((attendee) => attendee.id == id);
    } catch (e) {
      throw Exception('Attendee with id $id not found');
    }
  }

  @override
  Future<Attendee> createAttendee(Attendee attendee) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));
    _attendees.add(attendee);
    return attendee;
  }

  @override
  Future<Attendee> updateAttendee(Attendee attendee) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _attendees.indexWhere((a) => a.id == attendee.id);
    if (index == -1) {
      throw Exception('Attendee with id ${attendee.id} not found');
    }
    _attendees[index] = attendee;
    return attendee;
  }

  @override
  Future<void> deleteAttendee(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _attendees.indexWhere((attendee) => attendee.id == id);
    if (index == -1) {
      throw Exception('Attendee with id $id not found');
    }
    _attendees.removeAt(index);
  }

  @override
  Future<List<Attendee>> getAttendeesByEventId(String eventId) async {
    // This would typically require fetching the event first to get attendee IDs
    // For now, we'll simulate this by returning a subset
    await Future.delayed(const Duration(milliseconds: 400));
    // In a real implementation, you'd filter by event's attendeeIds
    return List.unmodifiable(_attendees);
  }
}
