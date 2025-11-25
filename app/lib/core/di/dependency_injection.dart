import 'package:datasource/datasource.dart';
import 'package:services/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/features/events/bloc/events_bloc.dart';
import '../../presentation/features/attendees/bloc/attendees_bloc.dart';

/// Dependency injection setup
class DependencyInjection {
  // Datasources
  static EventDatasource get eventDatasource => EventDatasourceImpl();
  static AttendeeDatasource get attendeeDatasource => AttendeeDatasourceImpl();

  // Services
  static EventService get eventService => EventService(eventDatasource);
  static AttendeeService get attendeeService =>
      AttendeeService(attendeeDatasource);

  // Bloc providers
  static List<BlocProvider> get providers => [
    BlocProvider<EventsBloc>(
      create: (context) => EventsBloc(eventService)..add(const LoadEvents()),
    ),
    BlocProvider<AttendeesBloc>(
      create: (context) =>
          AttendeesBloc(attendeeService)..add(const LoadAttendees()),
    ),
  ];
}
