/// Event model representing an event entity
class Event {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final int maxAttendees;
  final List<String> attendeeIds;

  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.maxAttendees,
    this.attendeeIds = const [],
  });

  Event copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    String? location,
    int? maxAttendees,
    List<String>? attendeeIds,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      location: location ?? this.location,
      maxAttendees: maxAttendees ?? this.maxAttendees,
      attendeeIds: attendeeIds ?? this.attendeeIds,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'location': location,
      'maxAttendees': maxAttendees,
      'attendeeIds': attendeeIds,
    };
  }

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      date: DateTime.parse(json['date'] as String),
      location: json['location'] as String,
      maxAttendees: json['maxAttendees'] as int,
      attendeeIds:
          (json['attendeeIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Event &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          description == other.description &&
          date == other.date &&
          location == other.location &&
          maxAttendees == other.maxAttendees;

  @override
  int get hashCode =>
      id.hashCode ^
      title.hashCode ^
      description.hashCode ^
      date.hashCode ^
      location.hashCode ^
      maxAttendees.hashCode;

  @override
  String toString() {
    return 'Event{id: $id, title: $title, description: $description, date: $date, location: $location, maxAttendees: $maxAttendees}';
  }
}
