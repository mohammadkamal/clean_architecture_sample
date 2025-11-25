import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:domain/domain.dart';
import 'package:services/services.dart';

part 'events_event.dart';
part 'events_state.dart';

class EventsBloc extends Bloc<EventsEvent, EventsState> {
  final EventService _eventService;

  EventsBloc(this._eventService) : super(EventsInitial()) {
    on<LoadEvents>(_onLoadEvents);
    on<RefreshEvents>(_onRefreshEvents);
    on<DeleteEvent>(_onDeleteEvent);
  }

  Future<void> _onLoadEvents(
    LoadEvents event,
    Emitter<EventsState> emit,
  ) async {
    emit(EventsLoading());
    try {
      final events = await _eventService.getEvents();
      emit(EventsLoaded(events: events));
    } catch (e) {
      emit(EventsError(message: ErrorHandler.handleError(e)));
    }
  }

  Future<void> _onRefreshEvents(
    RefreshEvents event,
    Emitter<EventsState> emit,
  ) async {
    if (state is EventsLoaded) {
      emit((state as EventsLoaded).copyWith(isRefreshing: true));
    }
    try {
      final events = await _eventService.getEvents();
      emit(EventsLoaded(events: events));
    } catch (e) {
      emit(EventsError(message: ErrorHandler.handleError(e)));
    }
  }

  Future<void> _onDeleteEvent(
    DeleteEvent event,
    Emitter<EventsState> emit,
  ) async {
    if (state is EventsLoaded) {
      try {
        await _eventService.deleteEvent(event.eventId);
        final events = await _eventService.getEvents();
        emit(EventsLoaded(events: events));
      } catch (e) {
        emit(EventsError(message: ErrorHandler.handleError(e)));
      }
    }
  }
}
