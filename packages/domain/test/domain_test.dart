import 'package:flutter_test/flutter_test.dart';

import 'package:domain/domain.dart';

void main() {
  test('Event model should be created correctly', () {
    final event = Event(
      id: '1',
      title: 'Test Event',
      description: 'Test Description',
      date: DateTime.now(),
      location: 'Test Location',
      maxAttendees: 100,
    );
    expect(event.id, '1');
    expect(event.title, 'Test Event');
    expect(event.maxAttendees, 100);
  });

  test('Attendee model should be created correctly', () {
    final attendee = Attendee(
      id: '1',
      name: 'Test User',
      email: 'test@example.com',
      registrationDate: DateTime.now(),
    );
    expect(attendee.id, '1');
    expect(attendee.name, 'Test User');
    expect(attendee.email, 'test@example.com');
  });
}
