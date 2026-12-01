import 'package:flutter_test/flutter_test.dart';

void main(){
  group('My Test Group', () {
    test('My Test Case', () {
      final result = 2 + 2;
      expect(result, equals(4));
    });
  });
}