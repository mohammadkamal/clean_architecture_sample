part of 'events_bloc.dart';

abstract class EventsState extends Equatable {
  const EventsState();

  @override
  List<Object> get props => [];
}

class EventsInitial extends EventsState {}

class EventsLoading extends EventsState {}

class EventsLoaded extends EventsState {
  final List<Event> events;
  final bool isRefreshing;

  const EventsLoaded({required this.events, this.isRefreshing = false});

  EventsLoaded copyWith({List<Event>? events, bool? isRefreshing}) {
    return EventsLoaded(
      events: events ?? this.events,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }

  @override
  List<Object> get props => [events, isRefreshing];
}

class EventsError extends EventsState {
  final String message;

  const EventsError({required this.message});

  @override
  List<Object> get props => [message];
}
