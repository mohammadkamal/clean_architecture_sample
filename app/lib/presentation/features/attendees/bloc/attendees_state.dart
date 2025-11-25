part of 'attendees_bloc.dart';

abstract class AttendeesState extends Equatable {
  const AttendeesState();

  @override
  List<Object> get props => [];
}

class AttendeesInitial extends AttendeesState {}

class AttendeesLoading extends AttendeesState {}

class AttendeesLoaded extends AttendeesState {
  final List<Attendee> attendees;
  final bool isRefreshing;

  const AttendeesLoaded({required this.attendees, this.isRefreshing = false});

  AttendeesLoaded copyWith({List<Attendee>? attendees, bool? isRefreshing}) {
    return AttendeesLoaded(
      attendees: attendees ?? this.attendees,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }

  @override
  List<Object> get props => [attendees, isRefreshing];
}

class AttendeesError extends AttendeesState {
  final String message;

  const AttendeesError({required this.message});

  @override
  List<Object> get props => [message];
}
