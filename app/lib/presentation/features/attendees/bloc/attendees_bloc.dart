import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:domain/domain.dart';
import 'package:services/services.dart';

part 'attendees_event.dart';
part 'attendees_state.dart';

class AttendeesBloc extends Bloc<AttendeesEvent, AttendeesState> {
  final AttendeeService _attendeeService;

  AttendeesBloc(this._attendeeService) : super(AttendeesInitial()) {
    on<LoadAttendees>(_onLoadAttendees);
    on<RefreshAttendees>(_onRefreshAttendees);
    on<DeleteAttendee>(_onDeleteAttendee);
  }

  Future<void> _onLoadAttendees(
    LoadAttendees event,
    Emitter<AttendeesState> emit,
  ) async {
    emit(AttendeesLoading());
    try {
      final attendees = await _attendeeService.getAttendees();
      emit(AttendeesLoaded(attendees: attendees));
    } catch (e) {
      emit(AttendeesError(message: ErrorHandler.handleError(e)));
    }
  }

  Future<void> _onRefreshAttendees(
    RefreshAttendees event,
    Emitter<AttendeesState> emit,
  ) async {
    if (state is AttendeesLoaded) {
      emit((state as AttendeesLoaded).copyWith(isRefreshing: true));
    }
    try {
      final attendees = await _attendeeService.getAttendees();
      emit(AttendeesLoaded(attendees: attendees));
    } catch (e) {
      emit(AttendeesError(message: ErrorHandler.handleError(e)));
    }
  }

  Future<void> _onDeleteAttendee(
    DeleteAttendee event,
    Emitter<AttendeesState> emit,
  ) async {
    if (state is AttendeesLoaded) {
      try {
        await _attendeeService.deleteAttendee(event.attendeeId);
        final attendees = await _attendeeService.getAttendees();
        emit(AttendeesLoaded(attendees: attendees));
      } catch (e) {
        emit(AttendeesError(message: ErrorHandler.handleError(e)));
      }
    }
  }
}
