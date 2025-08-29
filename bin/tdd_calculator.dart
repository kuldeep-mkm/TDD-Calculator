import 'package:test/test.dart';
import 'calculator.dart';

void main() {
  final calculate = Calculator();

  test('returns 0 for empty string', () {
    expect(calculate.add(""), 0);
  });

  test('returns number itself if single number', () {
    expect(calculate.add("1"), 1);
  });

  test('returns sum of two numbers', () {
    expect(calculate.add("1,5"), 6);
  });

  test('handles new lines between numbers', () {
    expect(calculate.add("1\n2,3"), 6);
  });

  test('handles custom delimiters', () {
    expect(calculate.add("//;\n1;2"), 3);
  });

  test('throws exception for negative numbers', () {
    expect(() => calculate.add("1,-5"), throwsException);
  });

  test('throws exception for negative numbers', () {
    expect(() => calculate.add("1,-5,-4"), throwsException);
  });
}
