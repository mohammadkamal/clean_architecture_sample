# Clean Architecture Sample - Monorepo

This project demonstrates a clean architecture implementation using a monorepo structure with Flutter packages.

## Project Structure

```
clean_architecture_sample/
├── app/                          # Flutter application
│   └── lib/
│       ├── core/                 # Core functionality
│       │   └── di/              # Dependency injection
│       └── presentation/         # Presentation layer
│           ├── features/        # Feature modules
│           │   ├── events/      # Events feature
│           │   └── attendees/   # Attendees feature
│           └── home/            # Home screen
└── packages/                     # Shared packages
    ├── domain/                  # Domain layer (business logic)
    │   └── lib/
    │       └── models/          # Domain models
    ├── datasource/              # Data layer
    │   └── lib/
    │       └── datasources/     # Data source implementations
    └── services/                # Service layer
        └── lib/
            ├── errors/          # Error handling
            └── services/        # Business services
```

## Architecture Layers

### Domain Layer
- Contains business entities (models)
- Pure Dart code, no dependencies on Flutter or external packages
- Models: `Event`, `Attendee`

### Datasource Layer
- Implements data sources (abstract interfaces)
- Currently uses in-memory storage (can be easily replaced with API/database)
- Depends on: `domain`

### Services Layer
- Contains business logic and error handling
- Implements use cases
- Depends on: `domain`, `datasource`

### Presentation Layer (App)
- Contains UI and state management
- Uses BLoC pattern for state management
- Depends on: `domain`, `datasource`, `services`

## Features

### Events Feature
- List all events
- View event details
- Delete events
- Refresh events list
- Error handling

### Attendees Feature
- List all attendees
- View attendee details
- Delete attendees
- Refresh attendees list
- Error handling

## Error Handling

The services layer includes comprehensive error handling:
- `AppException`: Base exception class
- `NetworkException`: Network-related errors
- `NotFoundException`: Data not found errors
- `ValidationException`: Validation errors
- `ServerException`: Server errors
- `UnknownException`: Unknown errors
- `ErrorHandler`: Utility for handling and formatting errors

## Getting Started

1. **Install dependencies:**
   ```bash
   cd app
   flutter pub get
   ```

2. **Run the app:**
   ```bash
   flutter run
   ```

## Monorepo Structure

This project uses a monorepo approach where:
- Each package is a separate Flutter package
- Packages are referenced using path dependencies
- The app is the main Flutter application that depends on all packages

## Clean Architecture Principles

1. **Dependency Rule**: Dependencies point inward
   - Presentation → Services → Datasource → Domain
   - Domain has no dependencies

2. **Separation of Concerns**: Each layer has a single responsibility

3. **Independence**: Business logic is independent of frameworks and UI

4. **Testability**: Each layer can be tested independently

## Future Enhancements

- Add API integration in datasource layer
- Add local database (e.g., Hive, SQLite)
- Add more comprehensive error handling
- Add unit and integration tests
- Add feature flags
- Add analytics
