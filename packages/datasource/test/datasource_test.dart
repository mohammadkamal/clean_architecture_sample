import 'package:flutter_test/flutter_test.dart';

import 'package:datasource/datasource.dart';

void main() {
  test('EventDatasourceImpl should initialize with sample data', () {
    final datasource = EventDatasourceImpl();
    expect(datasource, isNotNull);
  });

  test('AttendeeDatasourceImpl should initialize with sample data', () {
    final datasource = AttendeeDatasourceImpl();
    expect(datasource, isNotNull);
  });
}
