import 'package:flutter_test/flutter_test.dart';

import 'package:services/services.dart';
import 'package:datasource/datasource.dart';

void main() {
  test('EventService should be created correctly', () {
    final datasource = EventDatasourceImpl();
    final service = EventService(datasource);
    expect(service, isNotNull);
  });

  test('AttendeeService should be created correctly', () {
    final datasource = AttendeeDatasourceImpl();
    final service = AttendeeService(datasource);
    expect(service, isNotNull);
  });

  test('ErrorHandler should handle errors correctly', () {
    final error = NetworkException(message: 'Network error');
    final message = ErrorHandler.handleError(error);
    expect(message, contains('Network error'));
  });
}
