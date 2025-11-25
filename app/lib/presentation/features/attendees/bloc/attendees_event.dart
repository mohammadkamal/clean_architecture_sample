part of 'attendees_bloc.dart';

abstract class AttendeesEvent extends Equatable {
  const AttendeesEvent();

  @override
  List<Object> get props => [];
}

class LoadAttendees extends AttendeesEvent {
  const LoadAttendees();
}

class RefreshAttendees extends AttendeesEvent {
  const RefreshAttendees();
}

class DeleteAttendee extends AttendeesEvent {
  final String attendeeId;

  const DeleteAttendee(this.attendeeId);

  @override
  List<Object> get props => [attendeeId];
}
