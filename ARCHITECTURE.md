# Clean Architecture Implementation

This document describes the clean architecture implementation in this project.

## Architecture Overview

The project follows Clean Architecture principles with clear separation of concerns across multiple layers:

```
┌─────────────────────────────────────────────┐
│         Presentation Layer (App)            │
│  - UI Components (Screens, Widgets)         │
│  - State Management (BLoC)                  │
│  - Dependency Injection                     │
└─────────────────┬───────────────────────────┘
                  │ depends on
┌─────────────────┴───────────────────────────┐
│           Services Layer                    │
│  - Business Logic                           │
│  - Error Handling                           │
│  - Use Cases                                │
└─────────────────┬───────────────────────────┘
                  │ depends on
┌─────────────────┴───────────────────────────┐
│          Datasource Layer                   │
│  - Data Sources (Abstract Interfaces)       │
│  - Data Implementations                     │
└─────────────────┬───────────────────────────┘
                  │ depends on
┌─────────────────┴───────────────────────────┐
│           Domain Layer                      │
│  - Business Entities (Models)               │
│  - No Dependencies                          │
└─────────────────────────────────────────────┘
```

## Layer Details

### Domain Layer (`packages/domain`)

**Purpose**: Contains business entities and pure business logic.

**Contents**:
- `models/event.dart` - Event entity
- `models/attendee.dart` - Attendee entity

**Rules**:
- No dependencies on other layers
- Pure Dart code (no Flutter dependencies)
- Contains only business logic and entities

### Datasource Layer (`packages/datasource`)

**Purpose**: Defines and implements data access.

**Contents**:
- `datasources/event_datasource.dart` - Event data source interface and implementation
- `datasources/attendee_datasource.dart` - Attendee data source interface and implementation

**Current Implementation**: In-memory storage (easily replaceable with API/database)

**Dependencies**: `domain`

### Services Layer (`packages/services`)

**Purpose**: Contains business logic, use cases, and error handling.

**Contents**:
- `services/event_service.dart` - Event business logic
- `services/attendee_service.dart` - Attendee business logic
- `errors/app_exception.dart` - Custom exception classes
- `errors/error_handler.dart` - Error handling utilities

**Features**:
- Validation logic
- Error handling and transformation
- Business rules enforcement

**Dependencies**: `domain`, `datasource`

### Presentation Layer (`app/lib/presentation`)

**Purpose**: UI and user interactions.

**Structure**:
```
presentation/
├── features/
│   ├── events/
│   │   ├── bloc/              # State management
│   │   │   ├── events_bloc.dart
│   │   │   ├── events_event.dart
│   │   │   └── events_state.dart
│   │   └── screens/
│   │       ├── events_list_screen.dart
│   │       └── event_detail_screen.dart
│   └── attendees/
│       ├── bloc/
│       │   ├── attendees_bloc.dart
│       │   ├── attendees_event.dart
│       │   └── attendees_state.dart
│       └── screens/
│           ├── attendees_list_screen.dart
│           └── attendee_detail_screen.dart
├── home/
│   └── home_screen.dart       # Main navigation
└── core/
    └── di/
        └── dependency_injection.dart
```

**State Management**: BLoC pattern

**Dependencies**: `domain`, `datasource`, `services`

## Dependency Flow

The dependency rule states that dependencies should point inward:

1. **Presentation** → **Services** → **Datasource** → **Domain**
2. **Domain** has no dependencies
3. Outer layers depend on inner layers, never the reverse

This ensures:
- Business logic is independent of frameworks
- Easy testing of each layer in isolation
- Easy replacement of implementations (e.g., swap datasource implementations)

## Error Handling

The error handling strategy:

1. **Exceptions** are caught in the Services layer
2. **AppException** hierarchy provides typed exceptions:
   - `NetworkException`
   - `NotFoundException`
   - `ValidationException`
   - `ServerException`
   - `UnknownException`

3. **ErrorHandler** transforms exceptions into user-friendly messages
4. **Presentation** displays errors to users via UI

## Data Flow Example

### Loading Events

1. **UI** triggers `LoadEvents` event in `EventsBloc`
2. **BLoC** calls `EventService.getEvents()`
3. **Service** validates and calls `EventDatasource.getEvents()`
4. **Datasource** retrieves data (currently from memory)
5. **Data** flows back through layers: Datasource → Service → BLoC → UI
6. **UI** updates with new state

### Error Handling Flow

1. Error occurs in any layer
2. Caught in Service layer
3. Transformed to `AppException`
4. BLoC receives exception
5. Error state emitted
6. UI displays error message

## Testing Strategy

Each layer can be tested independently:

- **Domain**: Unit tests for models and business logic
- **Datasource**: Unit tests with mock data
- **Services**: Unit tests with mock datasources
- **Presentation**: Widget tests with mock BLoCs

## Future Enhancements

- Add repository pattern between Service and Datasource
- Add use cases for more complex business logic
- Implement API datasource
- Add local database (Hive, SQLite)
- Add comprehensive test coverage
- Add dependency injection framework (GetIt, injectable)
