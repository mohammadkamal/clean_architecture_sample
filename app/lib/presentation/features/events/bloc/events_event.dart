part of 'events_bloc.dart';

abstract class EventsEvent extends Equatable {
  const EventsEvent();

  @override
  List<Object> get props => [];
}

class LoadEvents extends EventsEvent {
  const LoadEvents();
}

class RefreshEvents extends EventsEvent {
  const RefreshEvents();
}

class DeleteEvent extends EventsEvent {
  final String eventId;

  const DeleteEvent(this.eventId);

  @override
  List<Object> get props => [eventId];
}
