import 'package:domain/domain.dart';

/// Abstract interface for event data source
abstract class EventDatasource {
  Future<List<Event>> getEvents();
  Future<Event> getEventById(String id);
  Future<Event> createEvent(Event event);
  Future<Event> updateEvent(Event event);
  Future<void> deleteEvent(String id);
}

/// In-memory implementation of event datasource
class EventDatasourceImpl implements EventDatasource {
  final List<Event> _events = [];

  EventDatasourceImpl() {
    // Initialize with some sample data
    _events.addAll([
      Event(
        id: '1',
        title: 'Flutter Conference 2024',
        description: 'Annual Flutter developer conference',
        date: DateTime.now().add(const Duration(days: 30)),
        location: 'San Francisco, CA',
        maxAttendees: 500,
        attendeeIds: ['1', '2'],
      ),
      Event(
        id: '2',
        title: 'Mobile App Summit',
        description: 'Learn about mobile app development trends',
        date: DateTime.now().add(const Duration(days: 45)),
        location: 'New York, NY',
        maxAttendees: 300,
        attendeeIds: ['1'],
      ),
      Event(
        id: '3',
        title: 'Clean Architecture Workshop',
        description: 'Hands-on workshop on clean architecture',
        date: DateTime.now().add(const Duration(days: 60)),
        location: 'Seattle, WA',
        maxAttendees: 100,
        attendeeIds: [],
      ),
    ]);
  }

  @override
  Future<List<Event>> getEvents() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return List.unmodifiable(_events);
  }

  @override
  Future<Event> getEventById(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _events.firstWhere((event) => event.id == id);
    } catch (e) {
      throw Exception('Event with id $id not found');
    }
  }

  @override
  Future<Event> createEvent(Event event) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));
    _events.add(event);
    return event;
  }

  @override
  Future<Event> updateEvent(Event event) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _events.indexWhere((e) => e.id == event.id);
    if (index == -1) {
      throw Exception('Event with id ${event.id} not found');
    }
    _events[index] = event;
    return event;
  }

  @override
  Future<void> deleteEvent(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _events.indexWhere((event) => event.id == id);
    if (index == -1) {
      throw Exception('Event with id $id not found');
    }
    _events.removeAt(index);
  }
}
