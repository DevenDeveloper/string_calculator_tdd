import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator_tdd/string_calculator.dart';

void main() {
  group('StringCalculator', () {
    late StringCalculator calculator;

    setUp(() {
      calculator = StringCalculator();
    });

    test('should return 0 for empty string', () {
      expect(calculator.add(''), 0);
    });

    test('should return the number itself for single number input', () {
      expect(calculator.add('1'), 1);
    });

    test('should return sum of two numbers separated by comma', () {
      expect(calculator.add('1,2'), 3);
    });

    test('should handle unknown amount of numbers', () {
      expect(calculator.add('1,2,3'), 6);
      expect(calculator.add('1,2,3,4,5'), 15);
    });

    test('should handle newlines between numbers', () {
      expect(calculator.add('1\n2,3'), 6);
    });

    test('should support different delimiters', () {
      expect(calculator.add('//;\n1;2'), 3);
      expect(calculator.add('//|\n1|2|3'), 6);
    });

    test('should throw exception for negative numbers', () {
      expect(() => calculator.add('-1'), throwsA(isA<Exception>()));
      expect(() => calculator.add('1,-2'), throwsA(isA<Exception>()));
    });

    test('should show all negative numbers in exception message', () {
      try {
        calculator.add('1,-2,-3');
        fail('Expected exception to be thrown');
      } catch (e) {
        expect(e.toString(), contains('negatives not allowed'));
        expect(e.toString(), contains('-2'));
        expect(e.toString(), contains('-3'));
      }
    });

    test('should ignore numbers bigger than 1000', () {
      expect(calculator.add('2,1001'), 2);
      expect(calculator.add('1,2,1000,1001'), 1003);
    });

    test('should support delimiters of any length', () {
      expect(calculator.add('//[***]\n1***2***3'), 6);
      expect(calculator.add('//[----]\n1----2----3'), 6);
    });

    test('should support multiple delimiters', () {
      expect(calculator.add('//[*][%]\n1*2%3'), 6);
      expect(calculator.add('//[;][,]\n1;2,3'), 6);
    });

    test('should support multiple delimiters with length > 1 char', () {
      expect(calculator.add('//[**][%%]\n1**2%%3'), 6);
      expect(calculator.add('//[***][---]\n1***2---3'), 6);
    });
  });
}
