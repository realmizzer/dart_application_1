import 'package:test/test.dart';
import 'package:dart_application_1/calculator.dart' as calculator;

void main() {
  group('Calculator', () {
    late int x;
    late int y;

    setUp(() {
      x = 3;
      y = 2;
    });

    test("correct add", () {
      var result = calculator.add(x, y);
      expect(result, equals(5));
    });

    test("add's correct type", () {
      var result = calculator.add(x, y);
      expect(result, isA<int>());
    });
  });
}